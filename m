From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] radare2: 2.7.0 -> 2.8.0, radare2-cutter: 1.6 -> 1.7, refactor
Date: Wed, 08 Aug 2018 08:07:44 +0000
Message-ID: <44650.c411323518@nixpkgs.nixlore.dev>
In-Reply-To: <44650@nixpkgs.nixlore.dev>
References: <44650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44650#issuecomment-411323518
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now we have a problem that we check CS_TIP, which breaks `radare2-for-cutter`:

```
unpacking source archive /nix/store/7jx11qyfkdswvwhqnz20v6m703rk94sg-source
source root is source
patching sources
CS_TIP mismatch
builder for '/nix/store/99phyhxdssng0i5lb5vwmklk05nph36q-radare2-for-cutter-1.6.drv' failed with exit code 1
```

It is probably the best to move radare2-cutter to the radare2 directory and let it have its own pinning.

Regarding update.py:

```
if len(sys.argv) > 2:
  expression_file = sys.argv[1]
else:
  expression_file = "default.nix"
```
