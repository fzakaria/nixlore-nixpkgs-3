From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dockerTools: add docs to docker build functions
Date: Thu, 29 Sep 2016 17:25:05 +0000
Message-ID: <19024.rc81189262@nixpkgs.nixlore.dev>
In-Reply-To: <19024.rc81187820@nixpkgs.nixlore.dev>
References: <19024@nixpkgs.nixlore.dev> <19024.rc81187820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19024#discussion_r81189262
X-GitHub-Login: adnelson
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

No, the nix parser looks for the left-most indentation in a `''` string and uses that as the zeroth column in the string. Putting the heredoc at indentation 0 in the nix expression has the effect of indenting everything else.
