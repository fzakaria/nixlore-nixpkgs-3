From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bulidkite agent does not work anymore
Date: Sun, 08 Mar 2020 15:04:02 +0000
Message-ID: <82042.c596215235@nixpkgs.nixlore.dev>
In-Reply-To: <82042@nixpkgs.nixlore.dev>
References: <82042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82042#issuecomment-596215235
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading on https://github.com/golang/go/issues/37436, this seems to be a kernel bug causing memory corruption, and only if the kernel is built with gcc9. It's not limited to go applications per se, it just shows up there more visibly.

Go 1.14 introduced a runtime kernel version detection, once it detects a vulnerable version, it tries to `mlock` signal stacks, and panics loudly if that fails (which in principle the right thing, if you're on a vulnerable stack and unable to apply workarounds).

It seems however as this version detection has false positives, as it doesn't account for backported fixes: https://github.com/golang/go/issues/37436#issuecomment-591558921.
This causes go binaries built that way to fail under Ubuntu for example.

I'm not entirely sure what we do here. 
 - `2f060f6a676395d7e1f517122a629f12b793b5b4` switched `buildGoPackage` to 1.14, but 1.13 is also suffering from memory corruptions on really affected kernels, it just doesn't have logic to try to apply workarounds.
 - We don't necessarily have control about the kernel on non-NixOS system.
 - https://github.com/golang/go/issues/37436#issuecomment-591237929 mentions 5.4.0 - 5.4.1 are affected. NixOS  `master` is currently defaulting to 5.4.24, so I think we're another false positive, and the go runtimes kernel version detection is wrong.

I propose to take a close look at https://github.com/golang/go/blob/9d4717d5f1d9b8a16c52c46d2a670c230dc72cbc/src/runtime/os_linux_x86.go#L56, and how it behaves on our systems.
