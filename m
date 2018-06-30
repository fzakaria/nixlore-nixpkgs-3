From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.bencoding fails to build
Date: Sat, 30 Jun 2018 14:27:11 +0000
Message-ID: <42540.c401544545@nixpkgs.nixlore.dev>
In-Reply-To: <42540@nixpkgs.nixlore.dev>
References: <42540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42540#issuecomment-401544545
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I additionally see the failure with the patch applied. Are you sure you are compiling the same version locally?

```
[4 of 4] Compiling Data.BEncode     ( src/Data/BEncode.hs, dist/build/Data/BEncode.o )

src/Data/BEncode.hs:255:25: error: Not in scope: type variable ‘f’
    |
255 |          => GBEncodable f BValue
    |                         ^

src/Data/BEncode.hs:256:33: error: Not in scope: type variable ‘i’
    |
256 |          => BDict -> Result (M1 i c f p)
    |                                 ^

src/Data/BEncode.hs:256:37: error: Not in scope: type variable ‘f’
    |
256 |          => BDict -> Result (M1 i c f p)
    |                                     ^

src/Data/BEncode.hs:256:39: error: Not in scope: type variable ‘p’
    |
256 |          => BDict -> Result (M1 i c f p)
    |                                       ^
builder for '/nix/store/bs73g1fadbn9zv0wahphd9ml8qdazzfy-bencoding-0.4.3.0.drv' failed with exit code 1
```
