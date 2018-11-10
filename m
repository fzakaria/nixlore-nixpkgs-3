From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Scripted network doesn't bring bridges up
Date: Sat, 10 Nov 2018 20:14:19 +0000
Message-ID: <50208.c437618043@nixpkgs.nixlore.dev>
In-Reply-To: <50208@nixpkgs.nixlore.dev>
References: <50208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50208#issuecomment-437618043
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing the config to:

```
networking.interfaces.arian = {};
networking.bridges.arian.interfaces = {};
```

Fixes this issue.

Which I discovered by reading:
https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/containers-bridge.nix


However, I don't understand why this is true. it seems a bit odd / a bug
