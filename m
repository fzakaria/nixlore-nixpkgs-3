From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] betterlockscreen: init at 3.0.1
Date: Wed, 30 Jan 2019 22:14:17 +0000
Message-ID: <54966.rc252460053@nixpkgs.nixlore.dev>
In-Reply-To: <54966.rc252458596@nixpkgs.nixlore.dev>
References: <54966@nixpkgs.nixlore.dev> <54966.rc252458596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54966#discussion_r252460053
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/screensavers/betterlockscreen/default.nix b/pkgs/misc/screensavers/betterlockscreen/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    repo = "betterlockscreen";
> +    rev = version;
> +    sha256 = "0jc8ifb69shmd0avx6vny4m1w5dfxkkf5vnm7qcrmc8yflb0s3z6";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  patches = [ (substituteAll {

So replace with `substitute` instead, as it is only one occurrence, or?
I have only ever seen with `substituteAll`, including example here - https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/kitty/default.nix
