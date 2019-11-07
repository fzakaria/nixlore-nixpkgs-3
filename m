From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-cli: enable dbus functionality
Date: Thu, 07 Nov 2019 17:12:12 +0000
Message-ID: <72829.rc343770405@nixpkgs.nixlore.dev>
In-Reply-To: <72829.patch.a39fbee89e22@nixpkgs.nixlore.dev>
References: <72829@nixpkgs.nixlore.dev> <72829.patch.a39fbee89e22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72829#discussion_r343770405
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-cli/default.nix b/pkgs/applications/networking/instant-messengers/signal-cli/default.nix
> @@ -10,16 +10,24 @@ stdenv.mkDerivation rec {
>      sha256 = "1gvdifscyxmxn2dwlkqi684ahy5kbcj84mqda0m8l4aa8iaq1d59";
>    };
>  
> -  buildInputs = [ makeWrapper ];
> +  buildInputs = [ libmatthew_java dbus dbus_java ];

This should fix evaluation on macOS:
```suggestion
```

It is not required on Linux as far as I can see? Otherwise an additional `lib.optional` fixes it.
