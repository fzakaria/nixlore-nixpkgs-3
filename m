From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Conflicting definitions are checked even when their use is wrapped in `mkIf false`
Date: Tue, 30 Jun 2026 08:52:23 +0000
Message-ID: <26187.c4841578334@nixpkgs.nixlore.dev>
In-Reply-To: <26187@nixpkgs.nixlore.dev>
References: <26187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26187#issuecomment-4841578334
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot reproduce with a minimal repro like so:

```nix
let
  lib = import ./lib;
in
lib.evalModules {
  modules = [
    { options.foo = lib.mkEnableOption "foo"; }
    { foo = lib.mkIf true true; }
    { foo = lib.mkIf false false; }
  ];
}
```

and after speaking with @nelind3 privately i know that her issue was elsewhere.

going to close this as fixed.
