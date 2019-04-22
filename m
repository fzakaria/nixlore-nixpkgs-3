From: "roosemberth" <roosemberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-iris: 3.33.0 -> 3.36.0
Date: Mon, 22 Apr 2019 14:38:43 +0000
Message-ID: <59905.c485436089@nixpkgs.nixlore.dev>
In-Reply-To: <59905@nixpkgs.nixlore.dev>
References: <59905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59905#issuecomment-485436089
X-GitHub-Login: roosemberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested and working OK with spotify using the following derivation:

```
with (import ./default.nix {}).pkgs; buildEnv {
  name = "mopidy-with-extensions";
  paths = lib.closePropagation ([mopidy-spotify mopidy-iris]);
  pathsToLink = [ "/${python.sitePackages}" ];
  buildInputs = [ makeWrapper ];
  postBuild = ''
    makeWrapper ${mopidy}/bin/mopidy $out/bin/mopidy \
    --prefix PYTHONPATH : $out/${python.sitePackages}
  '';
}
```
