From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add checkPhase for pipenv
Date: Wed, 13 Nov 2019 18:04:30 +0000
Message-ID: <73349.c553528925@nixpkgs.nixlore.dev>
In-Reply-To: <73349@nixpkgs.nixlore.dev>
References: <73349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73349#issuecomment-553528925
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where will this test install to? We do not want it to create any additional content in $out.

It seems $out does not get polluted. Which, according to my very basic understanding, is expected, otherwise most packages' `checkPhase` tests would potentially pollute their $out.

```
[nix-shell:/nix/store/l8q8pp62v2a87qzzp70ddsl07i6pmzb6-pipenv-2018.11.26]$ grep -ri joke ./

[nix-shell:/nix/store/l8q8pp62v2a87qzzp70ddsl07i6pmzb6-pipenv-2018.11.26]$ ls lib/python3.7/site-packages/
pipenv	pipenv-2018.11.26.dist-info

[nix-shell:/nix/store/l8q8pp62v2a87qzzp70ddsl07i6pmzb6-pipenv-2018.11.26]$ ls bin/
pipenv	pipenv-resolver
```
