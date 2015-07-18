From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cargo: problem with CA certificates
Date: Sat, 18 Jul 2015 14:34:16 +0000
Message-ID: <8872.c122549862@nixpkgs.nixlore.dev>
In-Reply-To: <8872@nixpkgs.nixlore.dev>
References: <8872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8872#issuecomment-122549862
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We do have that version in nixpkgs, only it isn't the default one yet.

so we cold write this:

```
  cargo = callPackage ../development/tools/build-managers/cargo {
    rustPlatform = rustCargoPlatform;
    openssl = openssl_1_0_2;
  };
```

Or what would be the problem with that?
