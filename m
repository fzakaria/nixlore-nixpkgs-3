From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcdio-0.82 not building
Date: Sun, 04 Mar 2018 18:27:40 +0000
Message-ID: <36267.c370251524@nixpkgs.nixlore.dev>
In-Reply-To: <36267@nixpkgs.nixlore.dev>
References: <36267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36267#issuecomment-370251524
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into this a bit and it seems that both cmus and abcde can be built with newer libcdio (the `libcdio` attribute) however doing so requires packaging additional dependency https://github.com/rocky/libcdio-paranoia (which I assume was split off into a separate project / package at some point?). And since nothing else in the nixpkgs tree seems to depend on libcdio082 it could perhaps be dropped entirely?
