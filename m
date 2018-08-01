From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tensorflow build fails on master
Date: Wed, 01 Aug 2018 20:32:40 +0000
Message-ID: <31492.c409712507@nixpkgs.nixlore.dev>
In-Reply-To: <31492@nixpkgs.nixlore.dev>
References: <31492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31492#issuecomment-409712507
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With regard to the `bin.nix` variant and`tensorboard`, I added
```
rm $out/bin/tensorboard $out/bin/.tensorboard-wrapped
```
to the `postFixup` phase script of `tensorflow` and it solved the `pythonPackages` issue (tested both the GPU and CPU versions under Linux).
