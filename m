From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-vlsi: init at 8.3.5
Date: Sat, 02 May 2020 17:46:17 +0000
Message-ID: <86101.rc418987000@nixpkgs.nixlore.dev>
In-Reply-To: <86101.patch.69f54c1e199a@nixpkgs.nixlore.dev>
References: <86101@nixpkgs.nixlore.dev> <86101.patch.69f54c1e199a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86101#discussion_r418987000
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/magic-vlsi/default.nix b/pkgs/applications/science/electronics/magic-vlsi/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  postPatch = ''
> +    patchShebangs scripts/*
> +  '';
> +
> +  patches = [
> +    ./0001-strip-bin-prefix.patch
> +    ./0002-fix-format-security.patch

It'd be nice to upstream these, if you haven't already, so we can one day delete them from NixPkgs.
