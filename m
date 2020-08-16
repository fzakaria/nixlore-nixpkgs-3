From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Freeform modules
Date: Sun, 16 Aug 2020 12:27:00 +0000
Message-ID: <82743.c674520472@nixpkgs.nixlore.dev>
In-Reply-To: <82743@nixpkgs.nixlore.dev>
References: <82743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82743#issuecomment-674520472
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah figured it out: The previous implementation only checked option existence for config paths that are evaluated, while the new one checks all of them unconditionally. Here's an example that illustrates this:
```nix
(import <nixpkgs/lib>).evalModules {
  modules = [({ lib, ... }: {
    options.root = lib.mkOption {};
    options.foo.bar = lib.mkOption {};

    config.root = "root";
    config.foo.qux = "qux";
  })];
}
```
Evaluating with `nix-instantiate --eval -A config.root` previously worked because `config.foo` wasn't evaluated, so it would still fail with `nix-instantiate --eval -A config.foo`. With the new implementation, both commands fail. I think this change in behavior is justified, because there can be other reasons an option doesn't exist other than the config path not being evaluated (e.g. misspellings). In fact I think this change might even fix https://github.com/NixOS/nixpkgs/issues/36590 (Edit: It does!).

It looks like previously this was (ab)used to make evaluation not fail: https://github.com/NixOS/nixpkgs/blob/aeffd67cec5b76e327f244c7464a4254113836cc/nixos/modules/testing/test-instrumentation.nix#L11-L18
