From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wire-desktop: refactor to add Darwin support
Date: Tue, 23 Jul 2019 20:19:23 +0000
Message-ID: <64931.rc306513916@nixpkgs.nixlore.dev>
In-Reply-To: <64931.patch.4665e883b26b@nixpkgs.nixlore.dev>
References: <64931@nixpkgs.nixlore.dev> <64931.patch.4665e883b26b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64931#discussion_r306513916
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix b/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix
> @@ -1,103 +1,135 @@
> [...]
> -    comment = "Secure messenger for everyone";
> -    desktopName = "Wire Desktop";
> -    genericName = "Secure messenger";
> -    categories = "Network;InstantMessaging;Chat;VideoConference";
> +  linux = stdenv.mkDerivation rec {
> +    inherit pname version meta;
> +
> +    platforms = [ "x86_64-linux" ];

```suggestion
    meta.platforms = [ "x86_64-linux" ];
```

same for the other
