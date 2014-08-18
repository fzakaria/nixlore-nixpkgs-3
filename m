From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative management of user environments and config files
Date: Mon, 18 Aug 2014 16:02:15 +0000
Message-ID: <1750.c52513490@nixpkgs.nixlore.dev>
In-Reply-To: <1750@nixpkgs.nixlore.dev>
References: <1750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1750#issuecomment-52513490
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS is all or nothing. It's better you don't mess with nixos
configuration inside debian. That is, the simplest option is to install nix
in debian so that you can use the nixpkgs packages. But not nixos services.

About nixos in a subdirectory, I run a patched nixpkgs with this PR which
is still wip: https://github.com/NixOS/nixpkgs/pull/3143
Basically, you install nixos in a subdir like /nixos, nixos initrd will
mount your /dev/sdaX in something like /mnt/real-root and then
/mnt/real-root/nixos will be bind-mounted to /. It requires a little of
knowledge of linux and basic nixos.
If you are willing to do this setup I can help, however I highly suggest
you to first try out nixos in a VM or such if it's your first time.

On Mon, Aug 18, 2014 at 5:50 PM, Kamil Chmielewski <notifications@github.com

> wrote:
>
> As I understand NixOS I want to end up with configuration.nix like
> https://github.com/chaoflow/nixos-configurations/blob/master/configuration-eve.nix
> but build list of all systemPackages now using only Nix with my current
> Debian.
> @lethalman https://github.com/lethalman could you tell something more
> about NixOS in subdirectory of Debian? How can I install and run it that
> way?
>
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/1750#issuecomment-52511634.

##

www.debian.org - The Universal Operating System
