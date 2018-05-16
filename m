From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add nix->plist serialization functions
Date: Wed, 16 May 2018 23:44:52 +0000
Message-ID: <40508.c389700033@nixpkgs.nixlore.dev>
In-Reply-To: <40508@nixpkgs.nixlore.dev>
References: <40508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40508#issuecomment-389700033
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works for me:
```
with import <nixpkgs> {};
writeText "test" (builtins.toJSON {
  a = 0.33333333333333333333333333333333333;
})
```
It truncates at like 6 digits, so not a real double I guess.
