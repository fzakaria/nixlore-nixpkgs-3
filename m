From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endless sky: init at 0.9.4
Date: Fri, 09 Dec 2016 07:28:46 +0000
Message-ID: <21010.rc91669711@nixpkgs.nixlore.dev>
In-Reply-To: <21010.patch.bdfc6fd337e1@nixpkgs.nixlore.dev>
References: <21010@nixpkgs.nixlore.dev> <21010.patch.bdfc6fd337e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21010#discussion_r91669711
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1550,6 +1550,7 @@ in
>  
>    emscriptenStdenv = stdenv // { mkDerivation = buildEmscriptenPackage; };
>  
> +  endlessSky = callPackage ../games/endless-sky { };

Should be `endless-sky`, also please move the field to the `### GAMES` part of the file. I believe it should end up between these two lines:
```
  egoboo = callPackage ../games/egoboo { };

  eternity = callPackage ../games/eternity-engine { };
```
