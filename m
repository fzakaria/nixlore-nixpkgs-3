From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL certificates: figure out how libs/apps find them by default
Date: Tue, 23 Apr 2019 20:15:36 +0000
Message-ID: <8247.c485957453@nixpkgs.nixlore.dev>
In-Reply-To: <8247@nixpkgs.nixlore.dev>
References: <8247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8247#issuecomment-485957453
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I see, but there is a compile-time option in gnutls that specifies the default trust store url. My point is that if all libraries support using p11-kit one way or the other natively, then we should compile them that way, and then patch _only_ p11-kit to take the certificates location path from the env variable – that’s one patch (which may even be upstreamable) rather than a patch per crypto library.
