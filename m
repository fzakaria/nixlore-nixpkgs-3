From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Python: indicate whether a derivation provides a Python module
Date: Fri, 20 Oct 2017 17:45:26 +0000
Message-ID: <30606.c338276104@nixpkgs.nixlore.dev>
In-Reply-To: <30606@nixpkgs.nixlore.dev>
References: <30606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30606#issuecomment-338276104
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I first tried python package using ```mkDerivation``` I was really surprised that
```nix
stdenv.mkDerivation {
  #...
  buildInputs = with pythonPackages; [ foo ];
}
```
is not automatically transformed into
```nix
stdenv.mkDerivation rec {
  #...
  buildInputs = with pythonPackages; [ foo ];
  pythonPath = requiredModules buildInputs;
}
```
Or perhaps even do this in bash. Say, we could call ```buildPythonPath()``` on ```$buildInputs``` instead of ```$pythonPath```. I guess there must be a good reason to not do that. Is it because it can be too slow?
