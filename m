From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dockerTools: add docs to docker build functions
Date: Thu, 29 Sep 2016 17:37:00 +0000
Message-ID: <19024.rc81191903@nixpkgs.nixlore.dev>
In-Reply-To: <19024.rc81187820@nixpkgs.nixlore.dev>
References: <19024@nixpkgs.nixlore.dev> <19024.rc81187820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19024#discussion_r81191903
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -23,109 +41,134 @@ rec {
> [...]
> -password requisite pam_unix.so nullok sha512
> -session required pam_unix.so
> -EOF
> +    account sufficient pam_unix.so
> +    auth sufficient pam_rootok.so
> +    password requisite pam_unix.so nullok sha512
> +    session required pam_unix.so
> +    EOF

Oh, good call. I knew about the omission of common left-most indentation, but I wasn't paying close enough attention to the surrounding context / indentation. :+1:
