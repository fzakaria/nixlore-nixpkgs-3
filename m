From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't compile gtk2hs-buildtools with GHCJS
Date: Mon, 10 Aug 2015 20:37:01 +0000
Message-ID: <9175.c129598969@nixpkgs.nixlore.dev>
In-Reply-To: <9175@nixpkgs.nixlore.dev>
References: <9175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9175#issuecomment-129598969
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem seems to be that `/nix/store/*-ghcjs-0.1.0/lib/ghcjs-0.1.0/include_native` is not included in the header search path for the C preprocessor, which is referred to by the included `/nix/store/*-ghcjs-0.1.0/lib/ghcjs-0.1.0/include/ghcconfig.h`.
