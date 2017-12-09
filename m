From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GnuTLS fails to build for non-default nix store: Several packages fails to build because of mismatched sha256 hash
Date: Sat, 09 Dec 2017 23:27:59 +0000
Message-ID: <32052.c350513003@nixpkgs.nixlore.dev>
In-Reply-To: <32052@nixpkgs.nixlore.dev>
References: <32052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32052#issuecomment-350513003
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may compare the list of tests in the [CI](https://nix-cache.s3.amazonaws.com/log/2gn12z1pgilnrs4ycirkvmlmrvclra4x-gnutls-3.5.15.drv) (ending with `PASS: dtls-rehandshake-cert-2
`) with your list of tests to find out which is hanging. (Note that they are ordered differently in different runs.) To progress further without debugging the cause of the hang, you may disable gnutls tests by replacing `inherit doCheck;` with `doCheck = false;` in `pkgs/development/libraries/gnutls/generic.nix`.
