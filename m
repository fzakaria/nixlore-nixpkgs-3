From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeModulesClosure referencing nonsensical modules
Date: Tue, 06 Aug 2019 09:35:50 +0000
Message-ID: <57421.c518592624@nixpkgs.nixlore.dev>
In-Reply-To: <57421@nixpkgs.nixlore.dev>
References: <57421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57421#issuecomment-518592624
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah ok, running
```modprobe --config no-config -d /nix/store/id3ppcwynzpkavdrnjjy44fqanh02jci-linux-5.2.6/ --set-version '5.2.6' --show-depends i915```
manually on my system yields an entry of the form
```insmod /nix/store/id3ppcwynzpkavdrnjjy44fqanh02jci-linux-5.2.6//lib/modules/5.2.6/kernel/drivers/gpu/drm/i915/i915.ko.xz enable_psr=1```
Note the `enable_psr=1` part, which will get appended to the modules closure [here](https://github.com/NixOS/nixpkgs/blob/955480e6bf2f01f572cbb245397cbbcc8a4cee4f/pkgs/build-support/kernel/modules-closure.sh#L29).
