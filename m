From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] [wip] codesigning on Darwin
Date: Mon, 09 Apr 2018 17:21:25 +0000
Message-ID: <38624.c379828223@nixpkgs.nixlore.dev>
In-Reply-To: <38624@nixpkgs.nixlore.dev>
References: <38624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38624#issuecomment-379828223
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> unless you see this purely as a "we give Hydra signing keys and you only get signatures if you get your binaries from the binary cache" deal

That's mostly what I want. Everything should be done in config options though so you could also self-sign everything. Basically we want to be able to do something like:

```
nix-build --arg config "{ keychain = { file = /Users/user/nixpkgs.keychain; password = "secret"; identity = "nixpkgs"; }; }" -A gdb
```

And automatically have a signed GDB. I believe this is actually fairly similar to how binary cache signatures work.
