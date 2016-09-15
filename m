From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.linux.override { extraConfig = ... } stopped working?
Date: Thu, 15 Sep 2016 09:22:25 +0000
Message-ID: <17989.c247279097@nixpkgs.nixlore.dev>
In-Reply-To: <17989@nixpkgs.nixlore.dev>
References: <17989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17989#issuecomment-247279097
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note to self: an easier way to get the kernel config (no need to reboot):

```
$ nix-build nixos -A config.system.build.kernel && ~/forks/linux/scripts/extract-ikconfig ./result/bzImage
/nix/store/xqj3gvvxdc3zr5cqrngpixd821i5rf0g-linux-4.4.19
#
# Automatically generated file; DO NOT EDIT.
# Linux/x86_64 4.4.19 Kernel Configuration
#
CONFIG_64BIT=y
CONFIG_X86_64=y
CONFIG_X86=y
[...]
```
