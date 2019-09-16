From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openBinaryFile permission error when compiling haskell derivation
Date: Mon, 16 Sep 2019 21:11:00 +0000
Message-ID: <61963.c531959820@nixpkgs.nixlore.dev>
In-Reply-To: <61963@nixpkgs.nixlore.dev>
References: <61963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61963#issuecomment-531959820
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce your issue on `nixos-19.03` and fixed it by using this build command:

```
ghc --make Main.hs -o $out/bin/generate-site
```

The difference lies in not explicitly referencing the full path of Main.hs, but just to assume it in the current directory (which is the case).
