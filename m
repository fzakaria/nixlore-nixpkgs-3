From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openiscsi: 2.0-873 -> 2.0-877
Date: Wed, 21 Nov 2018 11:55:30 +0000
Message-ID: <50873.rc235358142@nixpkgs.nixlore.dev>
In-Reply-To: <50873.patch.6ce3525cf0ba@nixpkgs.nixlore.dev>
References: <50873@nixpkgs.nixlore.dev> <50873.patch.6ce3525cf0ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50873#discussion_r235358142
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/open-iscsi/default.nix b/pkgs/os-specific/linux/open-iscsi/default.nix
> @@ -1,26 +1,26 @@
> [...]
> -  buildInputs = [ automake autoconf libtool gettext utillinux openisns.lib openssl kmod ];
> -  
>    src = fetchFromGitHub {
>      owner = "open-iscsi";
>      repo = "open-iscsi";
> -    rev = "4c1f2d90ef1c73e33d9f1e4ae9c206ffe015a8f9";
> -    sha256 = "0h030zk4zih3l8z5662b3kcifdxlakbwwkz1afb7yf0cicds7va8";
> +    rev = "0ec3a81158ef32da0a2866f8e2cc2ab02f2e3662";

```suggestion
    rev = "${version}";
```
That should work? The version number is a tag in the repository.
