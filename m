From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Deprecate packageOverrides
Date: Sun, 15 Jul 2018 14:24:42 +0000
Message-ID: <43560.rc202544652@nixpkgs.nixlore.dev>
In-Reply-To: <43560.patch.20c51a2fd7ee@nixpkgs.nixlore.dev>
References: <43560@nixpkgs.nixlore.dev> <43560.patch.20c51a2fd7ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43560#discussion_r202544652
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/package-notes.xml b/doc/package-notes.xml
> @@ -517,14 +516,13 @@ packageOverrides = pkgs: {
> [...]
>     </para>
> 
>  <screen>
> -{
> -  packageOverrides = pkgs: with pkgs; {
> -    myEmacs = emacsWithPackages (epkgs: (with epkgs.melpaStablePackages; [
> +self: super: {
> +    myEmacs = self.emacsWithPackages (epkgs: (with epkgs.melpaStablePackages; [

nit: `super.emacsWithPackages`
