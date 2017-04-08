From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buku: 2.8 -> 2.9
Date: Sat, 08 Apr 2017 06:59:36 +0000
Message-ID: <24730.rc110512227@nixpkgs.nixlore.dev>
In-Reply-To: <24730.patch.c2a0f2584acb@nixpkgs.nixlore.dev>
References: <24730@nixpkgs.nixlore.dev> <24730.patch.c2a0f2584acb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24730#discussion_r110512227
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/buku/default.nix b/pkgs/applications/misc/buku/default.nix
> @@ -2,21 +2,22 @@
> [...]
> -  buildInputs = [
> +  propagatedBuildInputs = [
>      cryptography
>      beautifulsoup4
> +    requests2
> +    urllib3
>    ];
> -  propagatedBuildInputs = [ beautifulsoup4 ];

According to https://github.com/jarun/Buku/blob/master/setup.py#L34 these are all run-time dependencies. That's why I have updated this commit. Does this also needs to be fixed in 17.03?
