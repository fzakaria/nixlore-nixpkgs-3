From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] syncthingtray: init at 0.9.1
Date: Tue, 30 Jul 2019 13:27:24 +0000
Message-ID: <65480.rc308719714@nixpkgs.nixlore.dev>
In-Reply-To: <65480.rc308494484@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev> <65480.rc308494484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480#discussion_r308719714
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/syncthingtray/default.nix b/pkgs/applications/misc/syncthingtray/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    rev    = "v${version}";
> +    sha256 = "0ijwpwlwwbfh9fdfbwz6dgi6hpmaav2jm56mzxm6as50iwnb59fx";
> +  };
> +
> +  buildInputs = [ qtbase cpp-utilities qtutilities webviewProvider jsProvider ] 
> +    ++ lib.optional enableKioPlugin kio
> +    ++ lib.optional enablePlasmoid extra-cmake-modules
> +    ++ lib.optional enablePlasmoid plasma-framework

I coldn't figure out the differences from [the docs](https://nixos.org/nixpkgs/manual/#function-library-lib.lists.optionals).. with `lib.optionals` just used instead of `lib.optional`, I get:

```
error: value is a string while a list was expected, at /var/src/nixpkgs/pkgs/applications/misc/syncthingtray/default.nix:32:8
```
