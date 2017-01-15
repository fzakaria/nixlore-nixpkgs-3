From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] /bin/sh -> ${stdenv.shell}
Date: Sun, 15 Jan 2017 18:21:32 +0000
Message-ID: <21905.rc96144265@nixpkgs.nixlore.dev>
In-Reply-To: <21905.rc96137973@nixpkgs.nixlore.dev>
References: <21905@nixpkgs.nixlore.dev> <21905.rc96137973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21905#discussion_r96144265
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -82,7 +82,7 @@ rec {
>      export PATH=${shadow}/bin:$PATH
>      mkdir -p /etc/pam.d
>      if [[ ! -f /etc/passwd ]]; then
> -      echo "root:x:0:0::/root:/bin/sh" > /etc/passwd
> +      echo "root:x:0:0::/root:${stdenv.shell}" > /etc/passwd

(I have an insufficient information to figure out why, for docker's case)
