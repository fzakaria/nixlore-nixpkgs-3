From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slither: init at 0.3.0
Date: Mon, 10 Dec 2018 19:36:17 +0000
Message-ID: <50957.c445944000@nixpkgs.nixlore.dev>
In-Reply-To: <50957@nixpkgs.nixlore.dev>
References: <50957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50957#issuecomment-445944000
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this ready to be merged?

This issue still stands
> Also looks like it might want solc in PATH https://github.com/trailofbits/slither/blob/99767a1bb46e59c86f6b69933b56a251e6a89004/README.md#configuration

I'm not familiar with this software, so I'm not sure if this is appropriate, but this can be achieved with:
```nix
nativeBuildInputs = [ makeWrapper ];

postFixup = ''
  wrapProgram $out/bin/slither \
    --prefix PATH : "${stdenv.lib.makeBinPath [ solc ]}"
'';
```
