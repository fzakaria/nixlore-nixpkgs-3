From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: init at 20160708
Date: Mon, 11 Jul 2016 05:37:02 +0000
Message-ID: <16856.c231646143@nixpkgs.nixlore.dev>
In-Reply-To: <16856@nixpkgs.nixlore.dev>
References: <16856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16856#issuecomment-231646143
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wkennington/nixos/blob/master/common/sub/base-wireguard.nix

I've enabled it in my NixOS config so at least `ip` and `wg` work.

On Mon, Jul 11, 2016, 1:07 AM Eric Sagnes notifications@github.com wrote:

> Motivation for this change
> 
> Wireguard sounds like a promising alternative https://www.wireguard.io/
> to openvpn.
> 
> The packaging seems fine but I cannot get the example to work, probably
> because the kernel module is not loaded.
> 
> I got the following error when testing
> 
> $ ip link add dev wg0 type wireguard                                                                       ~
> RTNETLINK answers: Operation not supported
> 
> I don't really know how to go from there, so any help or feedback is
> welcomed.
> Things done
> - Tested using sandboxing (nix.useChroot
>   http://nixos.org/nixos/manual/options.html#opt-nix.useChroot on
>   NixOS, or option build-use-chroot in nix.conf
>   http://nixos.org/nix/manual/#sec-conf-file on non-NixOS)
> - Built on platform(s)
>   - NixOS
>   - OS X
>   - Linux
> - Tested compilation of all pkgs that depend on this change using nix-shell
>   -p nox --run "nox-review wip"
> - Tested execution of all binary files (usually in ./result/bin/)
> - Fits CONTRIBUTING.md
>   https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md.
> 
> ---
> 
> ---
> 
> You can view, comment on, or merge this pull request online at:
> 
>   https://github.com/NixOS/nixpkgs/pull/16856
> Commit Summary
> - wireguard: init at 20160708
> 
> File Changes
> - _A_ pkgs/os-specific/linux/wireguard/default.nix
>   https://github.com/NixOS/nixpkgs/pull/16856/files#diff-0 (34)
> - _M_ pkgs/top-level/all-packages.nix
>   https://github.com/NixOS/nixpkgs/pull/16856/files#diff-1 (2)
> 
> Patch Links:
> - https://github.com/NixOS/nixpkgs/pull/16856.patch
> - https://github.com/NixOS/nixpkgs/pull/16856.diff
> 
> —
> You are receiving this because you are subscribed to this thread.
> Reply to this email directly, view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/16856, or mute the thread
> https://github.com/notifications/unsubscribe/ABsO_aszpqDjFe8AxBkCO6rac7qYNKHnks5qUc-cgaJpZM4JJCOf
> .
