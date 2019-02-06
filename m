From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: assert whether `name` or (`pname` and `version`) are given
Date: Wed, 06 Feb 2019 16:03:25 +0000
Message-ID: <53327.c461078636@nixpkgs.nixlore.dev>
In-Reply-To: <53327@nixpkgs.nixlore.dev>
References: <53327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53327#issuecomment-461078636
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is needed anymore. Nix shows an error if name is missing:

```
(import ./. {}).stdenv.mkDerivation {}
```

results in

```
error: derivation name missing
```
