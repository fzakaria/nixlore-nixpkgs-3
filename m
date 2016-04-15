From: "wandernauta" <wandernauta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify fails with 'undefined symbol SSL_CTX_set_alpn_protos'
Date: Fri, 15 Apr 2016 16:49:58 +0000
Message-ID: <14729.c210543335@nixpkgs.nixlore.dev>
In-Reply-To: <14729@nixpkgs.nixlore.dev>
References: <14729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14729#issuecomment-210543335
X-GitHub-Login: wandernauta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 'outside' libssl appears to have SSL_CTX_set_alpn_protos while the one Spotify bundles doesn't:

> ~ » nm /nix/store/cd50nc*-openssl-1.0.2g/lib/libssl.so.1.0.0 | grep -c SSL_CTX_set_alpn_protos
> 1
> ~ » nm /nix/store/l0361*-spotify-*/lib/spotify/libssl.so.1.0.0 |  grep -c SSL_CTX_set_alpn_protos
> 0

Edit: Looking at the nix expression for Spotify it appears not so much bundled as symlinked in.
