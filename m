From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fplll: 5.2.1 -> 5.3.0, python.pkgs.fpylll: 0.4.1dev -> 0.5.0dev
Date: Sun, 08 Dec 2019 18:25:14 +0000
Message-ID: <74372.rc355204975@nixpkgs.nixlore.dev>
In-Reply-To: <74372.patch.da7ca3fa87d4@nixpkgs.nixlore.dev>
References: <74372@nixpkgs.nixlore.dev> <74372.patch.da7ca3fa87d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74372#discussion_r355204975
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fplll/default.nix b/pkgs/development/libraries/fplll/default.nix
> @@ -3,12 +3,12 @@
> [...]
>    src = fetchFromGitHub {
>      owner = pname;
>      repo = pname;
>      rev = version;
> -    sha256 = "015qmrd7nfaysbv1hbwiprz9g6hnww1y1z1xw8f43ysb7k1b5nbg";
> +    sha256 = "0wxa4xs7as7y47h7i6prmk5r0srabdvrlkvza3j50pixir5swgvh";
>    };
>    nativeBuildInputs = [autoconf automake libtool gettext autoreconfHook];

the hook will bring in autotool binaries
```suggestion
  nativeBuildInputs = [gettext autoreconfHook];
```
