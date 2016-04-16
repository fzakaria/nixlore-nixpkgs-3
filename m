From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify fails with 'undefined symbol SSL_CTX_set_alpn_protos'
Date: Sat, 16 Apr 2016 02:16:21 +0000
Message-ID: <14729.c210715598@nixpkgs.nixlore.dev>
In-Reply-To: <14729@nixpkgs.nixlore.dev>
References: <14729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14729#issuecomment-210715598
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been fixed on master and release-16.03 with spotify package 1.0.27.. Not sure how to get this into 16.09pre. 50e8994

The openssl bundled into spotify is actually placed by the spotify .nix file. The fix changes the linked version of spotify from openssl_1_0_1 to openssl .

> nm /nix/store/cd50nc*-openssl-1.0.2g/lib/libssl.so.1.0.0 | grep -c SSL_CTX_set_alpn_protos
> 1
> 
> nm /nix/store/*spotify-1.0.27*/lib/spotify/libssl.so.1.0.0 | grep -c SSL_CTX_set_alpn_protos
> 1
