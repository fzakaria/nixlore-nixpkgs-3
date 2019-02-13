From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] lxqt: 0.13.0 -> 0.14.0
Date: Wed, 13 Feb 2019 11:13:58 +0000
Message-ID: <55365.rc256350004@nixpkgs.nixlore.dev>
In-Reply-To: <55365.rc256345926@nixpkgs.nixlore.dev>
References: <55365@nixpkgs.nixlore.dev> <55365.rc256345926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55365#discussion_r256350004
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lxqt/screengrab/default.nix b/pkgs/desktops/lxqt/screengrab/default.nix
> @@ -1,17 +1,21 @@
> [...]
> +    sha256 = "1iqrmf581x9ab6zzjxm2509gg6fkn7hwril4v0aki7n7dgxw1c4g";
>    };
>  
> -  nativeBuildInputs = [ cmake pkgconfig ];
> +  nativeBuildInputs = [
> +    cmake
> +    pkgconfig
> +    autoPatchelfHook # fix libuploader.so and libextedit.so not found

> Probably should open an issue in nixpkgs and eventually figure out what the issue is.

I can do that after the PR is merged.
