From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngspice: Move shared library to a new derivation
Date: Sat, 24 Mar 2018 19:40:34 +0000
Message-ID: <37670.rc176918014@nixpkgs.nixlore.dev>
In-Reply-To: <37670.rc176917987@nixpkgs.nixlore.dev>
References: <37670@nixpkgs.nixlore.dev> <37670.rc176917987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37670#discussion_r176918014
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libngspice/default.nix b/pkgs/development/libraries/libngspice/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  configureFlags = [ "--with-ngshared" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "The Next Generation Spice (Electronic Circuit Simulator)";
> +    homepage = http://ngspice.sourceforge.net;
> +    license = with licenses; [ "BSD" gpl2 ];
> +    maintainers = with maintainers; [ bgamari ];

You need to add yourself to `maintainers/maintainer-list.nix`
