From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idea: move meta to each package
Date: Sun, 02 Sep 2018 23:40:13 +0000
Message-ID: <45948.c417967906@nixpkgs.nixlore.dev>
In-Reply-To: <45948@nixpkgs.nixlore.dev>
References: <45948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45948#issuecomment-417967906
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although, it doesn't have the same effect, because the result of that will be an attrset
```nix
{ column = 3; file = "/home/infinisil/src/nixpkgs/pkgs/development/libraries/boost/1.55.nix"; line = 4; }
```

instead of a string. But tbh, I think this should be an attrset to begin with, it's easy for tools to construct a string from the attrset, but the inverse isn't easy and requires parsing.
