From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to get $buildPhase from a sub-shell of nix-shell
Date: Mon, 23 Jul 2018 18:58:46 +0000
Message-ID: <43405.c407165129@nixpkgs.nixlore.dev>
In-Reply-To: <43405@nixpkgs.nixlore.dev>
References: <43405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43405#issuecomment-407165129
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you just do:
```
nix-shell '<nixpkgs>' -A hello --run 'if [ -z "$buildPhase" ]; then eval buildPhase; else eval "$buildPhase"; fi'
```
 ?
