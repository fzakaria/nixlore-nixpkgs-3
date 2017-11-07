From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] ns-3: init at 28.0
Date: Tue, 07 Nov 2017 10:41:25 +0000
Message-ID: <31346.rc149329367@nixpkgs.nixlore.dev>
In-Reply-To: <31346.patch.863c2908f2a8@nixpkgs.nixlore.dev>
References: <31346@nixpkgs.nixlore.dev> <31346.patch.863c2908f2a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31346#discussion_r149329367
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/networking/ns3/default.nix b/pkgs/development/libraries/science/networking/ns3/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +# --enable-tests
> +, withTests ? true
> +, generateBindings ? false
> +
> +# All modules can be enabled by choosing 'all_modules'.
> +# included here the DCE mandatory ones
> +, modules ? [ "core" "network" "internet" "point-to-point"]
> +, pkgs

Please do not add `pkgs` and pass `gcc6`, `python` and `castxml` directly here.
