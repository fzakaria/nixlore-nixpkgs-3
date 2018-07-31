From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: respect cross compilation
Date: Tue, 31 Jul 2018 18:44:46 +0000
Message-ID: <43833.rc206641628@nixpkgs.nixlore.dev>
In-Reply-To: <43833.patch.f06942327ab6@nixpkgs.nixlore.dev>
References: <43833@nixpkgs.nixlore.dev> <43833.patch.f06942327ab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43833#discussion_r206641628
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
> @@ -27,6 +39,14 @@ patchShebangs() {
>          oldInterpreterLine=$(head -1 "$f" | tail -c+3)
>          read -r oldPath arg0 args <<< "$oldInterpreterLine"
> 
> +        if [ -z "$pathName" ]; then
> +            if [ -n "$strictDeps" ] && [[ "$f" = "${NIX_STORE_DIR-:/nix/store}"* ]]; then

Apparently the variable to check for is `$NIX_STORE`. And no other place has the default for `/nix/store` so neither should this.
