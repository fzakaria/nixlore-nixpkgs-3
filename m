From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailman-web: use default Nixpkgs Django
Date: Fri, 10 Apr 2020 19:41:44 +0000
Message-ID: <84896.rc406912187@nixpkgs.nixlore.dev>
In-Reply-To: <84896.patch.fd889b0f7333@nixpkgs.nixlore.dev>
References: <84896@nixpkgs.nixlore.dev> <84896.patch.fd889b0f7333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84896#discussion_r406912187
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailman/web.nix b/pkgs/servers/mail/mailman/web.nix
> @@ -15,6 +15,13 @@ buildPythonPackage rec {
>      leaveDotGit = true;
>    };
>  
> +  patches = [
> +    (fetchpatch {

do you mind adding a comment about what the intent of the patch is doing, and when the patch is likely not to be needed
```suggestion
  patches = [
    # does x, y, z. Should be able to be removed after >=X.Y.Z
    (fetchpatch {
```
