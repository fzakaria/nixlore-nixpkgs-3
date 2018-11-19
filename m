From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nodePackages: 8_x -> 10_x
Date: Mon, 19 Nov 2018 13:46:07 +0000
Message-ID: <50003.rc234622603@nixpkgs.nixlore.dev>
In-Reply-To: <50003.patch.25d6dc99bba6@nixpkgs.nixlore.dev>
References: <50003@nixpkgs.nixlore.dev> <50003.patch.25d6dc99bba6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50003#discussion_r234622603
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default-v10.nix b/pkgs/development/node-packages/default-v10.nix
> @@ -7,6 +7,70 @@ let
> [...]
> +    '';
> +  };
> +
> +  npm2nix = nodePackages."npm2nix-git://github.com/NixOS/npm2nix.git#5.12.0".override {
> +    postInstall = "npm run-script prepublish";
> +  };
> +
> +  phantomjs = nodePackages.phantomjs.override {

This line gives me an evaluation error since we no longer have `phantomjs`:
```
 echo nodePackages | nix repl .
...
error: attribute 'phantomjs' missing, at /home/gebner/nixpkgs/pkgs/development/node-packages/default-v10.nix:71:15
```
