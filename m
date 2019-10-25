From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] idid: init at 2.1.0
Date: Fri, 25 Oct 2019 12:59:38 +0000
Message-ID: <68968.rc339039129@nixpkgs.nixlore.dev>
In-Reply-To: <68968.patch.664fa9cae1c2@nixpkgs.nixlore.dev>
References: <68968@nixpkgs.nixlore.dev> <68968.patch.664fa9cae1c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68968#discussion_r339039129
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/idid/default.nix b/pkgs/applications/office/idid/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +let
> +  version = "2.1.0";
> +in
> +
> +mkDerivation {
> +  pname = "idid";
> +  inherit version;

you can write it like this:
```
mkDerivation rec {
  pname = "idid";
  version = "2.1.0";
```
