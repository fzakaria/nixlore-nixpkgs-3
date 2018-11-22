From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl depends on build-time perl
Date: Thu, 22 Nov 2018 18:31:49 +0000
Message-ID: <50921.c441100703@nixpkgs.nixlore.dev>
In-Reply-To: <50921@nixpkgs.nixlore.dev>
References: <50921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50921#issuecomment-441100703
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here.
```
output '/nix/store/c543xsvgcn5vz9q7p4qc14s58vasyhiw-openssl-1.0.2p-armv7l-unknown-linux-gnueabihf-bin' is not allowed to refer to the following paths:
  /nix/store/08nciki42z9yxxxk1xrx02kdhrf9ap4h-perl-5.28.0
```

perl is in nativeBuildInputs so I guess its normal that it references to the one used in build. Very confusing.

```
    nativeBuildInputs = [ perl ];
    buildInputs = stdenv.lib.optional withCryptodev cryptodevHeaders;  
```
