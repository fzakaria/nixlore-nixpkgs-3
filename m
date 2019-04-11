From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jekyll: "jekyll new" does not work
Date: Thu, 11 Apr 2019 19:17:44 +0000
Message-ID: <58126.c482269622@nixpkgs.nixlore.dev>
In-Reply-To: <58126@nixpkgs.nixlore.dev>
References: <58126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58126#issuecomment-482269622
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iblech thanks for the quick reply, that's perfectly fine and understandable. If you don't use Jekyll anymore I wouldn't recommend digging into it, feel free to ignore the rest of this issue. I'll leave it open though as it is still a relevant problem (I looked into it but didn't find an easy solution).

#### Current state (to document my findings)

I gave it a quick shot but it seems that there isn't any easy solution because the current wrapper is not very customizable.

A quick overview of my findings in case anyone finds this issue and wants to give it another shot:

The relevant files in `nixpkgs` (read it like a stack trace):
- `bundlerApp`: pkgs/development/ruby-modules/bundler-app/default.nix
- `basicEnv`: pkgs/development/ruby-modules/bundled-common/default.nix
- `postBuild`: pkgs/development/ruby-modules/bundled-common/functions.nix
- `genStubsScript`: pkgs/development/ruby-modules/bundled-common/gen-bin-stubs.rb

The last file is the one that actually generates the wrapper. We would probably need to change all of these files to pass an argument from `bundlerApp` all the way down to `genStubsScript` to change the behaviour and I'm also not sure if there will be any problems when `BUNDLE_GEMFILE` and/or `BUNDLE_GEMFILE` are not set. The first problem (`ruby` not in `$PATH`) could be solved in the same way (passing an attribute for `PATH` down to `genStubsScript`) or by adding yet another wrapper (not as nice but easier).

**Another viable (and maybe even better?) alternative would be to change Jekyll**. If Jekyll calls `bundler` with the correct `--path` and/or `--gemfile` options these problems should go away as well. One could look into opening an issue or making a PR.
**Edit**: The call is made here: [lib/jekyll/commands/new.rb#L157](https://github.com/jekyll/jekyll/blob/5fa93015a6f195e6ca436de470270693e93529af/lib/jekyll/commands/new.rb#L157)
