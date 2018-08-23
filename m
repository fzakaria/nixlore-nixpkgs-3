From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchgit` with `leaveDotGit = true` is still not completely deterministic
Date: Thu, 23 Aug 2018 09:34:40 +0000
Message-ID: <8567.c415354248@nixpkgs.nixlore.dev>
In-Reply-To: <8567@nixpkgs.nixlore.dev>
References: <8567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8567#issuecomment-415354248
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To actually build a Ruby gem from Git that used `git ls-files`, I had to add an intermediary derivation that recreated the index:
```nix
bundlerApp {
  pname = "<gem>";
  gemdir = ./.;

  gemConfig.<gem> = oldAttrs: {
    src = stdenv.mkDerivation {
      name = "<gem>-git";
      src = fetchgit {
        leaveDotGit = true;
        rev = "…";
        sha256 = "…";
        url = "…";
      };
      installPhase = ''
        ${git}/bin/git clone . "$out"
      '';
    };
  };

  ruby = ruby;
  exes = [ … ];
}
```
