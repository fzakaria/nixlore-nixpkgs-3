From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl: quoted arguments in curlOpts don't work
Date: Mon, 11 Jun 2018 04:38:57 +0000
Message-ID: <41820.c396120262@nixpkgs.nixlore.dev>
In-Reply-To: <41820@nixpkgs.nixlore.dev>
References: <41820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41820#issuecomment-396120262
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I honestly think someone would expect this to just work like that. Perhaps there should be a note somewhere, if no one is interested in supporting this, that you cannot use quoted args here.

Actually you can use such quoted args only in scripts (e.g. `buildPhase` or `postInstall`).

This could be made to work with Nix 2 and its structured attributes feature (even while maintaining compatibility with Nix 1):
```
curlOpts = [ "-H" "PRIVATE-TOKEN: XXXXXXX" ];
```
