From: "mateon1" <mateon1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ipfs-0.4.8-gxdeps broken on unstable
Date: Sun, 16 Apr 2017 23:20:07 +0000
Message-ID: <24704.c294379912@nixpkgs.nixlore.dev>
In-Reply-To: <24704@nixpkgs.nixlore.dev>
References: <24704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24704#issuecomment-294379912
X-GitHub-Login: mateon1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin 
The package management tool used by go-ipfs, is gx (`build-support/fetchgx`), which gets dependencies from IPFS. It first tries to use a local IPFS gateway `localhost:8080` if available, and otherwise falls back to public gateways at https://ipfs.io.
@matthiasbeyer 
From what I can tell from the error messages "x509" it seems like an SSL certificate issue, but don't quote me on that.
Note: I submitted the v0.4.8 PR, and tested it on NixOS with no issues, so I don't have any idea what's wrong here.
