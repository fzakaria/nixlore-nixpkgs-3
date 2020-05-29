From: "chip4" <chip4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.snowpack: init at 2.0.3
Date: Fri, 29 May 2020 05:56:15 +0000
Message-ID: <86371.c635775897@nixpkgs.nixlore.dev>
In-Reply-To: <86371@nixpkgs.nixlore.dev>
References: <86371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86371#issuecomment-635775897
X-GitHub-Login: chip4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

version 2.0.3 of snowpack is failing to build with `nix-build -A nodePackages.snowpack` with an npm postinstall script error from `esbuild@0.3.9`:
```
Error: Command failed: npm install --silent --prefer-offline --no-audit --progress=false esbuild-linux-64@0.3.9
```
This wasn't happening with snowpack version 1.7.1, I'll have to debug this issue and put up another PR if/when I have the time.
