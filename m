From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoclue2: 2.4.12 -> 2.5.1
Date: Fri, 30 Nov 2018 21:34:28 +0000
Message-ID: <48438.rc238009036@nixpkgs.nixlore.dev>
In-Reply-To: <48438.patch.607aefd9721f@nixpkgs.nixlore.dev>
References: <48438@nixpkgs.nixlore.dev> <48438.patch.607aefd9721f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48438#discussion_r238009036
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/geoclue/default.nix b/pkgs/development/libraries/geoclue/default.nix
> @@ -1,23 +1,26 @@
> [...]
> +    sha256 = "0vww6irijw5ss7vawkdi5z5wdpcgw4iqljn5vs3vbd4y3d0lzrbs";
>    };
>  
>    outputs = [ "out" "dev" "devdoc" ];
>  
>    nativeBuildInputs = [
> -    pkgconfig intltool wrapGAppsHook gobjectIntrospection
> +    pkgconfig meson ninja wrapGAppsHook python3 gobjectIntrospection

Maybe also add `vala`? 2.5.0 adds vapi support.
