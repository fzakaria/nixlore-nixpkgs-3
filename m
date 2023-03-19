From: "dzmitry-lahoda" <dzmitry-lahoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Sun, 19 Mar 2023 10:45:27 +0000
Message-ID: <9415.c1475201027@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-1475201027
X-GitHub-Login: dzmitry-lahoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It took me 1 badly working app (fallback to software rendering) and 3 non working apps (failed with different errors) to get  here(final app had PR with update, tried to run it). nixGL worked for me to make anki work (seems QT 6). with wrapper like 
```
  anki-wrapper = pkgs.writeShellApplication {
    name = "anki";
    text = ''
      ${pkgs.lib.meta.getExe pkgs.nixgl.nixGLIntel} ${pkgs.lib.meta.getExe pkgs.anki} 
    '';
  };
```
i am not experienced enough to write some `home-manager` extension to handle that uniformly or even write guide of possible fixes. so some list of possible fixes could help (may be each opengl app can reference it if run on non nix).
