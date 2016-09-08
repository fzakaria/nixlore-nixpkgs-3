From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't get module's options to be type-checked
Date: Thu, 08 Sep 2016 02:03:37 +0000
Message-ID: <17536.c245473376@nixpkgs.nixlore.dev>
In-Reply-To: <17536@nixpkgs.nixlore.dev>
References: <17536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17536#issuecomment-245473376
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `mkIf` content block must not be empty to get its condition evaluated (and type-checked).

This can be easily verified by setting `config` to the following:

```
config = mkIf (builtins.abort "unevaluated") {};
```

So, for example, if you change the `config` declaration to:

```
  config = lib.mkIf (config.test.someOption != []) {
    environment.systemPackages = [ pkgs.hello ];
  };
```

`config.test.someOption` will be evaluated and type-checked:

```
building Nix...
building the system configuration...
error: The option value `test.someOption' in `/tmp/configuration.nix' is not a list of integers.
```

Note: the `trace` contents doesn't appear because the list type-check fails first and abort the evaluation.
