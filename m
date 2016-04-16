From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk: search immodules.cache in $NIX_PROFILE
Date: Sat, 16 Apr 2016 04:56:01 +0000
Message-ID: <14568.c210735556@nixpkgs.nixlore.dev>
In-Reply-To: <14568@nixpkgs.nixlore.dev>
References: <14568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14568#issuecomment-210735556
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might not be a big concern, but there is this to keep in mind:

```
~/.mutt (master) λ bash -c "echo \$NIX_PROFILES"
/run/current-system/sw /nix/var/nix/profiles/default /home/cstrahan/.nix-profile

~/.mutt (master) λ sudo bash -c "echo \$NIX_PROFILES"

```

I would wonder if it would make sense to first check a variable along the lines of `$GTK3_IM_MODULE_FILE`, and if that environment variables doesn't exist, default to `/etc/gtk-3.0/immodules.cache`. In NixOS, we wouldn't need to export `$GTK3_IM_MODULE_FILE`, since things would still work by default. Then, if someone wants to override the cache (or they're on another distro), they can do so explicitly.

How does that sound?
