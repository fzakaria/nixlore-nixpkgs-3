From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cool-retro-term: fix on darwin
Date: Tue, 11 Dec 2018 17:40:42 +0000
Message-ID: <51830.rc240719017@nixpkgs.nixlore.dev>
In-Reply-To: <51830.patch.7f82302b8ee7@nixpkgs.nixlore.dev>
References: <51830@nixpkgs.nixlore.dev> <51830.patch.7f82302b8ee7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51830#discussion_r240719017
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cool-retro-term/default.nix b/pkgs/applications/misc/cool-retro-term/default.nix
> @@ -38,7 +46,7 @@ stdenv.mkDerivation rec {
>      '';
>      homepage = https://github.com/Swordifish90/cool-retro-term;
>      license = with stdenv.lib.licenses; [ gpl2 gpl3 ];

```suggestion
    license = stdenv.lib.licenses.gpl3Plus;
```

Source: https://github.com/Swordfish90/cool-retro-term/blob/master/app/qml/AboutDialog.qml#L97
