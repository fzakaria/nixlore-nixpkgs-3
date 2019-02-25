From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mattermost-desktop: 4.1.2 -> 4.2.0
Date: Mon, 25 Feb 2019 04:42:30 +0000
Message-ID: <56289.r207213236@nixpkgs.nixlore.dev>
In-Reply-To: <56289@nixpkgs.nixlore.dev>
References: <56289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56289#pullrequestreview-207213236
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hello @jokogr 

Could you please drop
```nix
phases = [ "unpackPhase" "installPhase" ];
```

and replace it with?
```nix
dontBuild = true;
dontConfigure = true;
```

We'd like to deprecate that.
See: https://github.com/NixOS/nixpkgs/issues/28910

Additionally, after inspecting the output I noticed that everything was
just copied to `$out` with no type of hierarchy.

Could you refactor the `installPhase` to not do that?

This can be as simple as coping everything to `$out/share/mattermost-desktop`
and then symlinking things from there.
