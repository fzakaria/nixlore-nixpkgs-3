From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support user-data in minimal ISO image (Was: Add cloud-init service to minimal ISO)
Date: Wed, 18 Apr 2018 10:46:11 +0000
Message-ID: <39076.c382345377@nixpkgs.nixlore.dev>
In-Reply-To: <39076@nixpkgs.nixlore.dev>
References: <39076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39076#issuecomment-382345377
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* when running `nix-shell -p cloud-init` on a recent minimal ISO (300MB) it
wanted to download 60MB
* cloud provider: Vultr
* the problem with just writing configuration.nix is that you need to have
an already-nixos image, which is not available on all cloud providers. The
ISO works almost anywhere.

On Wed, Apr 18, 2018 at 11:10 AM lewo <notifications@github.com> wrote:

> I'm currently using cloud-init to push ssh-keys but I think it would be
> better to push a configuration.nix and rebuild the system.
> There is a cloud-init module to write a file and another one to run a
> command. So, I think via user-data, we could write a configuration.nix
> file a run nixos-rebuild switch. But I never tryied.
>
> Do you know the size of the cloud-init closure?
> Which cloud provider or IAAS stack are you using?
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/39076#issuecomment-382319488>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AADWluIeekwClERvtY8L5YQMUYdYz7k9ks5tpwMLgaJpZM4TYkgY>
> .
>
