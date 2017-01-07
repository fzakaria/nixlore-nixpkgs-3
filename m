From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add nix-prefetch-source
Date: Sat, 07 Jan 2017 21:45:10 +0000
Message-ID: <21734.c271112293@nixpkgs.nixlore.dev>
In-Reply-To: <21734@nixpkgs.nixlore.dev>
References: <21734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21734#issuecomment-271112293
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofcourse everything could be reduced to (if we would make use some default values)

```nix
stdenv.mkDerivation {
  name = "blabla";
  src = fetchFromGitHubWithUpdate {
    owner = "NixOS";
    repo = "nixpkgs";
    branch = "master";
 };
}
```

in above example we would change ``maintainers/scripts/update.nix`` to also check for existence of ``src.updateScript`` and the ``passthru.updateScript = ...`` line is not needed anymore.
