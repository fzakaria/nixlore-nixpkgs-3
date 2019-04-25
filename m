From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Add passthru.updateScript to gnome pkgs
Date: Thu, 25 Apr 2019 10:15:11 +0000
Message-ID: <60198.rc278486168@nixpkgs.nixlore.dev>
In-Reply-To: <60198.patch.06fad89bd606@nixpkgs.nixlore.dev>
References: <60198@nixpkgs.nixlore.dev> <60198.patch.06fad89bd606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60198#discussion_r278486168
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hyena/default.nix b/pkgs/development/libraries/hyena/default.nix
> @@ -25,6 +25,12 @@ stdenv.mkDerivation rec {
>  
>    inherit monoDLLFixer;
>  
> +  passthru = {
> +    updateScript = gnome3.updateScript {
> +      packageName = pname;

```suggestion
      packageName = pname;
      versionPolicy = "none";
```
