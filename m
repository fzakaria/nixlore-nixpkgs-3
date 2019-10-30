From: "lightbulbjim" <lightbulbjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrct2: 0.2.3 -> 0.2.4
Date: Wed, 30 Oct 2019 20:32:02 +0000
Message-ID: <72212.rc340842763@nixpkgs.nixlore.dev>
In-Reply-To: <72212.rc340655116@nixpkgs.nixlore.dev>
References: <72212@nixpkgs.nixlore.dev> <72212.rc340655116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72212#discussion_r340842763
X-GitHub-Login: lightbulbjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openrct2/default.nix b/pkgs/games/openrct2/default.nix
> @@ -5,20 +5,20 @@
> [...]
>    objects-src = fetchFromGitHub {
>      owner = "OpenRCT2";
>      repo = "objects";
> -    rev = "v1.0.11";
> -    sha256 = "1bh7mngpqnhzwnhhawq5y3a6hbvwxis2yagk4dcmc4w1fifq2y66";
> +    rev = "v1.0.12";
> +    sha256 = "0vfhyldc8nfvkg4d9kry669haxz2165walbxzgza7pqpnd7aqgrf";
>    };

`replays` is only used for tests, which we don't currently run. 

If we want to run tests then we'll need to include [googletest](https://github.com/google/googletest/) in the derivation. I'm not sure if there's a quick and easy way to disable the download, so we might need to patch `test/tests/CMakeLists.txt` as well.

Thoughts?
