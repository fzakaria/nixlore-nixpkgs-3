From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sane cross-compiling through bootstrapping
Date: Sun, 15 Jan 2017 14:10:50 +0000
Message-ID: <21268.c272697543@nixpkgs.nixlore.dev>
In-Reply-To: <21268@nixpkgs.nixlore.dev>
References: <21268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21268#issuecomment-272697543
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy Thinking back to my `{ pkgs, buildPackages }: ...` strawman argument, perhaps the real solution is extending nix with recursive patterns: 

```
{ pkgs = { foo, bar, baz, .. }
, buildPackages = { foo, bar, baz, .. }
}:

...
```
