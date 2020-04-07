From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qcad: init at v3.24.2.1
Date: Tue, 07 Apr 2020 21:13:09 +0000
Message-ID: <81209.rc405116542@nixpkgs.nixlore.dev>
In-Reply-To: <81209.patch.1e44e651e7b3@nixpkgs.nixlore.dev>
References: <81209@nixpkgs.nixlore.dev> <81209.patch.1e44e651e7b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81209#discussion_r405116542
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qcad/default.nix b/pkgs/applications/misc/qcad/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +mkDerivationWith stdenv.mkDerivation rec {
> +  pname = "qcad";
> +  version = "v3.24.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "qcad";
> +    repo = "qcad";
> +    rev = version;

```suggestion
    rev = "v${version}";
```
