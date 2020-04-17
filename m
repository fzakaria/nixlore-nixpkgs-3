From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] systemd: 243.7 -> 245
Date: Fri, 17 Apr 2020 20:54:29 +0000
Message-ID: <85334.rc410464791@nixpkgs.nixlore.dev>
In-Reply-To: <85334.patch.ba770e599c34@nixpkgs.nixlore.dev>
References: <85334@nixpkgs.nixlore.dev> <85334.patch.ba770e599c34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85334#discussion_r410464791
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/0007-Add-some-NixOS-specific-unit-directories.patch b/pkgs/os-specific/linux/systemd/0007-Add-some-NixOS-specific-unit-directories.patch
> @@ -0,0 +1,107 @@
> [...]
> +Date: Fri, 19 Dec 2014 14:46:17 +0100
> +Subject: [PATCH 07/27] Add some NixOS-specific unit directories
> +
> +Look in /nix/var/nix/profiles/default/lib/systemd for units provided
> +by packages in the default (system-wide) profile, and in
> +/etc/systemd-mutable/system for persistent, mutable units (not
> +recommended).
> +

I think we can drop this entire patch without affecting behaviour.
It will do useless lookups on directories that dont exist on NixOS; so what? Less patches is better.

Furthermore `/nix/var/nix/profiles/default` doesn't even exist on NixOS and nobody seems to have noticed that systemd units in the user's profile aren't picked up so I think we can drop it.

`/etc/systemd-mutable` is not documented in the manual. Only in the Dysnomia docs  (https://github.com/svanderburg/dysnomia) which is not an official NixOS project;  I think Dysnomia should either carry these systemd patches themselves; or store runtime state (temporarily) in `/run/systemd/system` instead.  

With all that into consideration I think we can fully drop this patch without any change in behaviour
