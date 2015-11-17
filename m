From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation about stdenv.mkDerivation builder insufficent.
Date: Tue, 17 Nov 2015 16:28:32 +0000
Message-ID: <11098.c157421337@nixpkgs.nixlore.dev>
In-Reply-To: <11098@nixpkgs.nixlore.dev>
References: <11098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11098#issuecomment-157421337
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you specify the `builder` attribute, you replace the entire default builder with the script you provide, which means that all other attributes you've set have no longer any effect.

The proper way to do what you're trying to achieve is to set

```
preConfigure = "autoconf && libtoolize -qi";
```

and to remove the `builder`.
