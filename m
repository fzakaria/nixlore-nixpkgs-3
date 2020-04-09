From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] razergenie: init at 0.8.1
Date: Thu, 09 Apr 2020 14:35:40 +0000
Message-ID: <84812.rc406250734@nixpkgs.nixlore.dev>
In-Reply-To: <84812.patch.63045c989cbb@nixpkgs.nixlore.dev>
References: <84812@nixpkgs.nixlore.dev> <84812.patch.63045c989cbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84812#discussion_r406250734
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/razergenie/default.nix b/pkgs/applications/misc/razergenie/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +}:
> +
> +let
> +  version = "0.8.1";
> +  pname = "razergenie";
> +
> +in stdenv.mkDerivation rec {
> +  name = "${pname}-${version}";

We usually declare pname and version as separate attributes, so this should create the same result:
```suggestion
  inherit pname version;
```
