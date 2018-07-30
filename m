From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electron-cash: 3.1.6 -> 3.3.1
Date: Mon, 30 Jul 2018 01:31:46 +0000
Message-ID: <43390.c408722699@nixpkgs.nixlore.dev>
In-Reply-To: <43390@nixpkgs.nixlore.dev>
References: <43390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43390#issuecomment-408722699
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using [this gross workaround I just thought of](https://gist.github.com/samueldr/76942d829b1ecd838520bcadf560691f) I am able to run most Qt apps in that situation. This update seems to run fine with this. (Read the comments in the gist for details about how.)

```
~/tmp/nixpkgs/nixpkgs-43390 $ nix-verify -A electron-cash
 $ exec env -i NIXPKGS_ALLOW_UNFREE=1 nix-build -A electron-cash
/nix/store/0s68rakzip5ghigvivgx184kzcx2f52j-electron-cash-3.3

~/tmp/nixpkgs/nixpkgs-43390 $ qt-run result/bin/electron-cash
```

This gets the thumbs-up of probably working as-designed. (It probably works when used in a profile or environment when other Qt apps work.)

> EDIT: This works when HEAD is at the author's commit, [223bde8ff697a4b521bc08865098a680ca0a7f9d](https://github.com/NixOS/nixpkgs/pull/43390/commits/223bde8ff697a4b521bc08865098a680ca0a7f9d) comitted 27 days ago; as per ofborg's output, looks like a dependency broke meanwhile on master?
