From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SWT reproducibility
Date: Sat, 27 Apr 2019 08:30:48 +0000
Message-ID: <59999.rc279148152@nixpkgs.nixlore.dev>
In-Reply-To: <59999.patch.29fedf210f6e@nixpkgs.nixlore.dev>
References: <59999@nixpkgs.nixlore.dev> <59999.patch.29fedf210f6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59999#discussion_r279148152
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/java/canonicalize-jar.nix b/pkgs/build-support/java/canonicalize-jar.nix
> @@ -0,0 +1,11 @@
> +{ stdenvNoCC, unzip, zip }:

Perhaps could have
```nix
{ substituteAll, unzip, zip }:

substituteAll {
  name = "canonicalize-jar";
  src = ./canonicalize-jar.sh;
  unzip = "${unzip}/bin/unzip";
  zip = "${zip}/bin/zip";
}
```
instead? Then you get the
```
  preferLocalBuild = true;
  allowSubstitutes = false;
```
arguments for free…
