From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] john: build with recent gcc
Date: Sat, 05 May 2018 16:22:14 +0000
Message-ID: <39929.rc186266138@nixpkgs.nixlore.dev>
In-Reply-To: <39929.patch.7ac652df4b15@nixpkgs.nixlore.dev>
References: <39929@nixpkgs.nixlore.dev> <39929.patch.7ac652df4b15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39929#discussion_r186266138
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/john/default.nix b/pkgs/tools/security/john/default.nix
> @@ -69,6 +69,6 @@ stdenv.mkDerivation rec {
>      license = licenses.gpl2;
>      homepage = https://github.com/magnumripper/JohnTheRipper/;
>      maintainers = with maintainers; [ offline ];
> -    platforms = platforms.unix;
> +    platforms = filter (p: p != "aarch64-linux") platforms.unix;

Several other packages do this but it doesn't seem to work with the new platform logic, which I don't fully understand yet. The only working solution that I found so far is an old-style whitelist: 
`platforms = [  "x86_64-linux" "x86_64-darwin"];`
