From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.nltk: 3.2.5 -> 3.4
Date: Sat, 13 Apr 2019 19:49:42 +0000
Message-ID: <59204.rc275130113@nixpkgs.nixlore.dev>
In-Reply-To: <59204.patch.6dee8a1dee39@nixpkgs.nixlore.dev>
References: <59204@nixpkgs.nixlore.dev> <59204.patch.6dee8a1dee39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59204#discussion_r275130113
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nltk/default.nix b/pkgs/development/python-modules/nltk/default.nix
> @@ -1,17 +1,25 @@
> [...]
> -  propagatedBuildInputs = [ six ];
> +  propagatedBuildInputs = [ six ] ++ lib.optional (!isPy3k) singledispatch;
>  
> -  disabled = pythonOlder "2.7" || pythonOlder "3.4" && (pythonAtLeast "3.0");
> +  # TODO: remove patch during update to new version
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/nltk/nltk/commit/3966111cbf2f35fb86082b2f12acd90d75e9b8bb.patch";

```suggestion
      url = https://github.com/nltk/nltk/commit/3966111cbf2f35fb86082b2f12acd90d75e9b8bb.patch;
```
