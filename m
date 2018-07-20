From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] WIP lib.duration: add basic duration functions
Date: Fri, 20 Jul 2018 14:41:38 +0000
Message-ID: <43852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43852
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I wanted a more structured and unified way to represent various time durations (e.g. timeouts and such things) in [Home Manager](https://github.com/rycee/home-manager) and figured it was general enough that there might be an interest to add it to Nixpkgs instead of just HM.

While the majority of code is centered around a few utility functions, my main interest is the included `duration` type for the module system. Using it you can have a module along the lines

```nix
{ config, lib, ... }:

with lib;

{
  options = {
    value = mkOption {
      type = types.duration;
      apply = durations.parse;
    };

    result = mkOption {
      type = types.str;
    };
  };

  config = {
    value = "1d 12h";
    result = "In millis: ${toString (durations.toMillis config.value)}";
  };
}
```

and `result` would then contain "In millis: 129600000".

I don't consider this ready for merge yet, this is mainly for discussion whether it is of any interest for inclusion in Nixpkgs.

###### Things done

The included tests pass.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43852
base-commit: ea36b975abb14bde0fbd11a58ad7768680e5823d
