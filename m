From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lesspass-cli: init at 9.0.0
Date: Mon, 29 Jul 2019 06:45:40 +0000
Message-ID: <63753.rc308075237@nixpkgs.nixlore.dev>
In-Reply-To: <63753.r267591275@nixpkgs.nixlore.dev>
References: <63753@nixpkgs.nixlore.dev> <63753.r267591275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63753#discussion_r308075237
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/lesspass/default.nix b/pkgs/tools/security/lesspass/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  checkPhase = ''
> +    mv lesspass lesspass.hidden  # ensure we're testing against *installed* package
> +    pytest tests
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Stateless password manager";
> +    homepage = https://github.com/lesspass/lesspass;

```suggestion
    homepage = https://lesspass.com;
```
