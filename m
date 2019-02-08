From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [18.09] Keybase updates
Date: Fri, 08 Feb 2019 18:42:42 +0000
Message-ID: <55429.rc255192469@nixpkgs.nixlore.dev>
In-Reply-To: <55429.rc255055128@nixpkgs.nixlore.dev>
References: <55429@nixpkgs.nixlore.dev> <55429.rc255055128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55429#discussion_r255192469
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/keybase/default.nix b/pkgs/tools/security/keybase/default.nix
> @@ -1,22 +1,20 @@
> [...]
>    dontRenameImports = true;
>  
> -  src = fetchFromGitHub {
> -    owner  = "keybase";
> -    repo   = "client";
> -    rev    = "v${version}";
> -    sha256 = "1gfxnqzs8msxmykg1zrhrrl2slmb29gl7b8s4m2g44zxaj91gfi9";
> +  src = fetchurl {

Why not just redefine` fetchFromGitHub` as(simplified):
```nix
{
   fetchFromGitHub = {owner, repo, rev, sha256}: fetchurl {
      inherit sha256;
      url = "https://github.com/${owner}/${repo}/archive/${rev}.tar.gz"
   };
}
```
Then?
There are plenty of packages using the function(which AFAIK was considered the best practice), and so we'd need to change all invocations in `nixpkgs` to ensure consistency and compatibility with Darwin.
