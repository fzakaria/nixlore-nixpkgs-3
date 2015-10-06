From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHCJS LTS package sets
Date: Tue, 06 Oct 2015 20:53:11 +0000
Message-ID: <10215.c145997250@nixpkgs.nixlore.dev>
In-Reply-To: <10215@nixpkgs.nixlore.dev>
References: <10215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10215#issuecomment-145997250
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not define the builtin packages conditionally, depending on the value of `ghc.isGhcjs`? 

```
self: super: {
  # core packages provided by ghcjs
  foo = if self.ghc.isGhcjs then null else self.foo_1_2_3;
  ...
}
```
