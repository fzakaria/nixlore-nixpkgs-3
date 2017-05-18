From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rustup can't find crate "std"
Date: Thu, 18 May 2017 23:03:33 +0000
Message-ID: <25863.c302564793@nixpkgs.nixlore.dev>
In-Reply-To: <25863@nixpkgs.nixlore.dev>
References: <25863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25863#issuecomment-302564793
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, unfortunately it is still broken. So what I did to run the unmodified toolchain, was to patch rustup to always to pass the executable as first argument to `ld-linux-x86-64.so.2` to avoid the use of patchelf. This worked well, however rust internally uses `/proc/self/exe` to find where its toolchain lives. Usually this works as `rustc` is the target of the `/proc/self/exe` symlink. However in our case it is the link loader `ld-linux-x86-64.so.2` outside of ~/.rustup. This is why everything breaks horrible. A hack around it, would be to copy `ld-linux-x86-64.so.2` to `~/.rustup/toolchains/<toolchain>/bin`.

I probably will mark this as broken or remove it again from nixpkgs, so other people will not waste their time and use the other options to install rust.
