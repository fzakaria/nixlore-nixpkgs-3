From: "glensc" <glensc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix missing default-policy.json in skopeo
Date: Tue, 14 Apr 2020 08:29:24 +0000
Message-ID: <82261.rc407957909@nixpkgs.nixlore.dev>
In-Reply-To: <82261.patch.a646f4b45436@nixpkgs.nixlore.dev>
References: <82261@nixpkgs.nixlore.dev> <82261.patch.a646f4b45436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82261#discussion_r407957909
X-GitHub-Login: glensc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/skopeo/default.nix b/pkgs/development/tools/skopeo/default.nix
> @@ -33,8 +33,8 @@ buildGoPackage {
>  
>    buildFlagsArray = ''
>      -ldflags=
> -    -X github.com/containers/skopeo/vendor/github.com/containers/image/signature.systemDefaultPolicyPath=${defaultPolicyFile}
> -    -X github.com/containers/skopeo/vendor/github.com/containers/image/internal/tmpdir.unixTempDirForBigFiles=/tmp
> +    -X github.com/containers/skopeo/vendor/github.com/containers/image/v5/signature.systemDefaultPolicyPath=${defaultPolicyFile}
> +    -X github.com/containers/skopeo/vendor/github.com/containers/image/v5/internal/tmpdir.unixTempDirForBigFiles=/tmp

you probably do not want this override. default is /var/tmp anyway, and it's the path for big temp files according to FHS spec.

- https://github.com/Homebrew/homebrew-core/pull/45834#issuecomment-546532018
