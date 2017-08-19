From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Gnuradio: Enable Darwin Support
Date: Sat, 19 Aug 2017 00:35:08 +0000
Message-ID: <27344.c323488253@nixpkgs.nixlore.dev>
In-Reply-To: <27344@nixpkgs.nixlore.dev>
References: <27344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27344#issuecomment-323488253
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current blockers for building on Darwin with master:

- [x] #30238 (qt4)
- [x] [gfortran](https://hydra.nixos.org/build/57639613) -> [fixed](https://hydra.nixos.org/build/59098957)

Check compatibility with #29740 as change to GCC6 as default occurred after qt4-darwin broke. Changes probably apply to this on Darwin.


also check how #27598 affects this.


notes: 

- pyqt4 fails in sandbox on darwin 10.11.6
- hupper tests fail 
- [new gr errors](https://gist.github.com/lukeadams/03133ffdaa51d2694348e8c23d607424)
