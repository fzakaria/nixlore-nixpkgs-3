From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build fails for python-igraph
Date: Fri, 11 Oct 2019 13:21:21 +0000
Message-ID: <70543.c541062011@nixpkgs.nixlore.dev>
In-Reply-To: <70543@nixpkgs.nixlore.dev>
References: <70543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70543#issuecomment-541062011
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried the following:
```nix
let
python = 
    let
      packageOverrides = self: super: {
        python-igraph = super.python-igraph.overridePythonAttrs(old: rec {
          installFlags = ["--install-option='--no-download --c-core-version 6'"];
        });
      };
    in
      pkgs.python3.override {inherit packageOverrides; self = python;};
  pythonHomePackages = pythonPackages: with pythonPackages; [
    python-igraph
  ];

in python.withPackages pythonHomePackages
```

It doesn't even bother about the C-core Version 6 that I asked:
```
Cannot find the C core of igraph on this system using pkg-config.
We will now try to download and compile the C core from scratch.
Version number of the C core: 0.7.1.post6
We will also try: 0.7.1
```

What am I doing wrong ?
