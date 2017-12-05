From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] callCabal2nix: Don't rebuild unchanged cabal file (Fixed #23880)
Date: Tue, 05 Dec 2017 13:57:16 +0000
Message-ID: <30751.c349311246@nixpkgs.nixlore.dev>
In-Reply-To: <30751@nixpkgs.nixlore.dev>
References: <30751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30751#issuecomment-349311246
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco what should I do when I do want to rebuild anytime I change the `rev` in 
```
          package_latest = hsuper.callCabal2nix "language-puppet" (pkgs.fetchFromGitHub {
            owner  = "xxxxx";    repo   = "language-puppet";
            rev = "2845454bd0bc95771d875df273adc63e24ddaded";
            sha256 = "1iz5gflicris9jf5fvzfv8i69hmsr432dbv4hrpvqk0z1sqh0qbb";
          }) { };
```
This is actually quite a common workflow for me right now. I want to get the latest revision of a package in github but the cabal file is left unchanged because it is not released yet.

Is there an easy way to do that without removing the cached derivation ?
