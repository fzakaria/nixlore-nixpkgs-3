From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stups: init at 1.1.21
Date: Wed, 06 Nov 2019 19:09:35 +0000
Message-ID: <71389.r312670849@nixpkgs.nixlore.dev>
In-Reply-To: <71389@nixpkgs.nixlore.dev>
References: <71389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71389#pullrequestreview-312670849
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general, the most common layout for a nix expression follows the order in which it evaluated then built:

the top-level attrs should roughly be:
```
pname
version
[disabled]
src
nativeBuildInputs
buildInputs
propagatedBuildInputs
patches
buildPhase + hooks
installPhase + hooks
checkPhase + hooks (and maybe checkInputs)
meta
```
checkPhase and checkInputs can be grouped together, but this is roughly the paradigm adhered to by most packages.
