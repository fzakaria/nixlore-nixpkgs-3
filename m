From: "Arfrever" <Arfrever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-packages.mozc: pin to protobuf 3.6 (fixes build breakage at HEAD)
Date: Sat, 20 Apr 2019 01:05:07 +0000
Message-ID: <59662.c485046635@nixpkgs.nixlore.dev>
In-Reply-To: <59662@nixpkgs.nixlore.dev>
References: <59662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59662#issuecomment-485046635
X-GitHub-Login: Arfrever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ###### Motivation for this change
> 
> [google/mozc#460](https://github.com/google/mozc/issues/460)

This would be relevant with Protobuf 3.7.0, but not with Protobuf 3.7.1.

https://github.com/protocolbuffers/protobuf/releases/tag/v3.7.1 says:
> Avoid marking generated C++ messages as final, though we will do this in a future release

I do not use NixOS, but in Gentoo I have successfully built Mozc with Protobuf 3.7.1.
In https://github.com/NixOS/nixpkgs/blob/985b9e47b8f4e96fcf4dc691e69e7813827b7ee5/pkgs/development/libraries/protobuf/3.7.nix I see:
```
 version = "3.7.0";
```
If you update it to `3.7.1`, then it should also work...
