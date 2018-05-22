From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] oracle-instantclient: simplify a lot, use autoPatchelfHook
Date: Tue, 22 May 2018 00:36:57 +0000
Message-ID: <40900.rc189749982@nixpkgs.nixlore.dev>
In-Reply-To: <40900.patch.9770699ebd11@nixpkgs.nixlore.dev>
References: <40900@nixpkgs.nixlore.dev> <40900.patch.9770699ebd11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40900#discussion_r189749982
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/oracle-instantclient/default.nix b/pkgs/development/libraries/oracle-instantclient/default.nix
> @@ -27,56 +25,27 @@ in stdenv.mkDerivation rec {
> [...]
> +  srcs = [
> +    (requireSource version "1" "basic" "43c4bfa938af741ae0f9964a656f36a0700849f5780a2887c8e9f1be14fe8b66")
> +    (requireSource version "1" "devel" "4c7ad8d977f9f908e47c5e71ce56c2a40c7dc83cec8a5c106b9ff06d45bb3442")
> +    (requireSource version "1" "sqlplus" "303e82820a10f78e401e2b07d4eebf98b25029454d79f06c46e5f9a302ce5552")
> +  ] ++ stdenv.lib.optional odbcSupport (requireSource version "2" "odbc" "e870c84d2d4be6f77c0760083b82b7ffbb15a4bf5c93c4e6c84f36d6ed4dfdf1");
>  
> -  nativeBuildInputs = [ rpmextract patchelf makeWrapper ];
> +  unpackCmd = "${rpmextract}/bin/rpmextract $curSrc";

Please add `rpmextract` to `nativeBuildInputs` since it is run during the build process. 
Then it will be available in `PATH` and you can omit the prefix `${rpmextract}/bin` here.
