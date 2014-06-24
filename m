From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docker: update to version 1.0.1
Date: Tue, 24 Jun 2014 08:25:38 +0000
Message-ID: <3028.c46944464@nixpkgs.nixlore.dev>
In-Reply-To: <3028@nixpkgs.nixlore.dev>
References: <3028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3028#issuecomment-46944464
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So yes, i think you can symlink units to /etc/systemd/system, but i'm
unsure if that's something you are supposed to do, just copy and patch
units in install and when i'll make nixos module i'll check it out.
On Jun 24, 2014 10:20 AM, "Jaka Hudoklin" jakahudoklin@gmail.com wrote:

> You are not supposed, and you also can't(because of the permissions),
> that's what nixos modules do. Packages are just plain packages, we do not
> leave system impure and install services user does not want, like other
> distros do.
> On Jun 24, 2014 1:06 AM, "Paul Colomiets" notifications@github.com
> wrote:
> 
> > @offlinehacker https://github.com/offlinehacker I'm not sure what you
> > mean. Probably I'm not supposed to make my own service units for docker in
> > /etc/nixos/configuration.nix, right? So docker pretends for it's own module
> > in nixos/modules which creates systemd units and adds "docker" group,
> > right?
> > 
> > —
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/pull/3028#issuecomment-46913712.
