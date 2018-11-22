From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openiscsi: 2.0-873 -> 2.0-877
Date: Thu, 22 Nov 2018 12:06:47 +0000
Message-ID: <50873.rc235702301@nixpkgs.nixlore.dev>
In-Reply-To: <50873.rc235700960@nixpkgs.nixlore.dev>
References: <50873@nixpkgs.nixlore.dev> <50873.rc235700960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50873#discussion_r235702301
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/open-iscsi/default.nix b/pkgs/os-specific/linux/open-iscsi/default.nix
> @@ -1,36 +1,38 @@
> [...]
> -  buildInputs = [ automake autoconf libtool gettext utillinux openisns.lib openssl kmod ];
> -  
>    src = fetchFromGitHub {
>      owner = "open-iscsi";
>      repo = "open-iscsi";
> -    rev = "4c1f2d90ef1c73e33d9f1e4ae9c206ffe015a8f9";
> -    sha256 = "0h030zk4zih3l8z5662b3kcifdxlakbwwkz1afb7yf0cicds7va8";
> +    rev = "refs/tags/${version}";

Or just `rev = version;` would be shorter but it is not sufficient here since the tag is `2.0.877` and not `2.0-877`.

Cleaner to use only dots in `version` to solve this
