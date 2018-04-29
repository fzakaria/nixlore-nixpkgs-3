From: "ivanbrennan" <ivanbrennan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't get nokogiri, a rails dependency, to build with bundlerEnv
Date: Sun, 29 Apr 2018 21:16:40 +0000
Message-ID: <18401.c385282445@nixpkgs.nixlore.dev>
In-Reply-To: <18401@nixpkgs.nixlore.dev>
References: <18401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18401#issuecomment-385282445
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jolmg Were you able to resolve this? I just packaged (using bundix) a gem that depends on nokogiri, and found I had to run bundix in a nix-shell with zlib and libiconv,
```
nix-shell -p bundix zlib libiconv --run 'bundix --magic'
```
I wonder if you were missing libiconv?
