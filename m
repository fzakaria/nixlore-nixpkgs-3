From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use builtins.unsafeGetAttrPos or similar to provide better module system locations
Date: Fri, 15 Mar 2019 00:24:26 +0000
Message-ID: <15417.c473114488@nixpkgs.nixlore.dev>
In-Reply-To: <15417@nixpkgs.nixlore.dev>
References: <15417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15417#issuecomment-473114488
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Really we could just use

```nix
(builtins.unsafeGetAttrPos "a" { a = null; }).file
```

as a default for `_file`, this always just returns the current Nix file (or `(string)` if there's no file).
