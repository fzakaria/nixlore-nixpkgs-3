From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3: fix on darwin
Date: Sat, 04 Nov 2017 17:11:15 +0000
Message-ID: <31055.c341913547@nixpkgs.nixlore.dev>
In-Reply-To: <31055@nixpkgs.nixlore.dev>
References: <31055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31055#issuecomment-341913547
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acowley I build `opencv3` using the following options on darwin:

```
nix-build -E '(import ./. {}).opencv3.override {enableIpp = true; enableContrib = true;}' --option build-use-sandbox true
```

Which options did you use? 

Maybe your changes are still needed for the options you enabled.
