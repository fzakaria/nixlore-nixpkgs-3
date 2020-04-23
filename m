From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tigervnc: unbreak the build (and add tests)
Date: Thu, 23 Apr 2020 06:02:16 +0000
Message-ID: <85124.rc413532021@nixpkgs.nixlore.dev>
In-Reply-To: <85124.rc407659275@nixpkgs.nixlore.dev>
References: <85124@nixpkgs.nixlore.dev> <85124.rc407659275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85124#discussion_r413532021
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/tigervnc.nix b/nixos/tests/tigervnc.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +      server.succeed("vncserver -kill :1")
> +    '';
> +  }) { inherit system; });
> +
> +in with pkgs; {
> +  testTigerVNC = makeVNCTest "tigervnc" tigervnc;
> +  testTightVNC = makeVNCTest "tightvnc" tightvnc;

Actually I use the same thing here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/networking/ferm/default.nix#L30
