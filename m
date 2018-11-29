From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steem: init at 0.20.6
Date: Thu, 29 Nov 2018 05:20:00 +0000
Message-ID: <51197.rc237355925@nixpkgs.nixlore.dev>
In-Reply-To: <51197.patch.344aa57a13ea@nixpkgs.nixlore.dev>
References: <51197@nixpkgs.nixlore.dev> <51197.patch.344aa57a13ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51197#discussion_r237355925
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/steem/default.nix b/pkgs/applications/altcoins/steem/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +  # These values are embedded into the respective binaries, but don't appear to be crucial.
> +  rev = "5d0a4327a22160eea8f1ffe5a7bad7c5ed813ac8";
> +  revDate = "Wed Oct 24 10:51:32 2018";
> +  sha256 = "1ylhp74myxy2ixlxrj8pfm0vfby15hzzr85ymwmlc0vba4si6in0";
> +  fcRev = "EmbeddedInSteemRepo";
> +  fcRevDate = revDate;
> +
> +  python3WithJinja = python3.pkgs.buildPythonApplication {

This confuses me.

How about `python3Env = python3.withPackages (ps: [ps.jinja2])`
And use that as a `buildInputs`?
##### Documented somewhere at https://nixos.org/nixpkgs/manual/#building-packages-and-applications
