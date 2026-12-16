From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/printing-firefox-remote: init
Date: Wed, 16 Dec 2026 23:30:10 +0000
Message-ID: <600500.rc4954831296@nixpkgs.nixlore.dev>
In-Reply-To: <600500.patch.9208cba9ad54@nixpkgs.nixlore.dev>
References: <600500@nixpkgs.nixlore.dev> <600500.patch.9208cba9ad54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600500#discussion_r4954831296
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/printing-firefox-remote.nix b/nixos/tests/printing-firefox-remote.nix
> @@ -0,0 +1,82 @@
> [...]
> +      start_all()
> +
> +      server.wait_for_unit("cups.service")
> +      server.wait_for_open_port(631)
> +
> +      client.wait_for_x()
> +      client.execute(
> +        "xterm -e '${lib.getExe pkgs.firefox} ${testFile}' >&2 &"

Also, this is the wrong `firefox`, this comes from the `pkgs` with which nixos tests were instantiated, which is not necessarily the same `pkgs` (or even host architecture) as `client` uses
