From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.iapws: init at 1.4
Date: Wed, 28 Aug 2019 17:15:40 +0000
Message-ID: <67620.rc318697722@nixpkgs.nixlore.dev>
In-Reply-To: <67620.patch.30b887e791c6@nixpkgs.nixlore.dev>
References: <67620@nixpkgs.nixlore.dev> <67620.patch.30b887e791c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67620#discussion_r318697722
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/iapws/default.nix b/pkgs/development/python-modules/iapws/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "3d7a7a17343157dacd3f654b7f82d1974492209756c4de99332d4f6b375227e6";
> +  };
> +
> +  propagatedBuildInputs = [ scipy ];
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
