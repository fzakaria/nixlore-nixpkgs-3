From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: fix #41106
Date: Sun, 17 May 2020 14:57:26 +0000
Message-ID: <87982.c629811540@nixpkgs.nixlore.dev>
In-Reply-To: <87982@nixpkgs.nixlore.dev>
References: <87982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87982#issuecomment-629811540
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So to test:


1. start xpra in daemon mode (with the #85694 countermeasure)
```sh
$ xpra start --fake-xinerama=no :100
```

2. attach
```sh
$ xpra attach :100
```

3. Check attach output for SyntaxErrors. There should be none iff the patch is applied.
```sh
$ tail -f /run/user/1001/xpra/:100.log
```
