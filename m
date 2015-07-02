From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit: give output a nicer name
Date: Thu, 02 Jul 2015 06:36:39 +0000
Message-ID: <5521.c117924148@nixpkgs.nixlore.dev>
In-Reply-To: <5521@nixpkgs.nixlore.dev>
References: <5521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5521#issuecomment-117924148
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it's the baseNameOf primop that doesn't like paths without a "/" in them:

```
nix-repl> baseNameOf "foo"
error: invalid file name ‘foo’
```
