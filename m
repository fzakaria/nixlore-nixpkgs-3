From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.html2text: Downgrade for old Python versions
Date: Tue, 29 Oct 2019 03:11:59 +0000
Message-ID: <72211.r308255178@nixpkgs.nixlore.dev>
In-Reply-To: <72211@nixpkgs.nixlore.dev>
References: <72211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72211#pullrequestreview-308255178
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

generally this done at the python-modules level, for examples:
```
  scikitlearn = let
    args = { inherit (pkgs) gfortran glibcLocales; };
  in
    if isPy3k then callPackage ../development/python-modules/scikitlearn args
    else callPackage ../development/python-modules/scikitlearn/0.20.nix args;
```

EDIT: just make a new expression, name it '2018.nix' and then do a calling convention like the one above
