From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tigervnc: unbreak the build (and add tests)
Date: Mon, 13 Apr 2020 19:08:35 +0000
Message-ID: <85124.rc407659275@nixpkgs.nixlore.dev>
In-Reply-To: <85124.patch.fc496ee3cc1b@nixpkgs.nixlore.dev>
References: <85124@nixpkgs.nixlore.dev> <85124.patch.fc496ee3cc1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85124#discussion_r407659275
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

Ok. Maybe the renaming was not the best idea. Just spotted that it tests two different implementations. However trying to build this, still causes infinite recursion.
