From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Squeezelite updates and refactor
Date: Mon, 07 Oct 2019 15:29:51 +0000
Message-ID: <70637.rc332086782@nixpkgs.nixlore.dev>
In-Reply-To: <70637.patch.15d92e5d117d@nixpkgs.nixlore.dev>
References: <70637@nixpkgs.nixlore.dev> <70637.patch.15d92e5d117d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70637#discussion_r332086782
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/squeezelite/default.nix b/pkgs/applications/audio/squeezelite/default.nix
> @@ -26,7 +68,8 @@ stdenv.mkDerivation {
>    meta = with stdenv.lib; {
>      description = "Lightweight headless squeezebox client emulator";
>      homepage = https://github.com/ralph-irving/squeezelite;
> -    license = licenses.gpl3;
> +    license = with licenses; [ gpl3 ] ++ optional dsdSupport [ bsd2 ];
> +    maintainers = maintainers.samdoshi;

in case others want to join, make it easier for them
```suggestion
    maintainers = with maintainers; [ samdoshi ];
```
