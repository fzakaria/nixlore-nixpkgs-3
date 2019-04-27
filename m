From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: fix cross-build
Date: Sat, 27 Apr 2019 21:08:55 +0000
Message-ID: <51842.c487319912@nixpkgs.nixlore.dev>
In-Reply-To: <51842@nixpkgs.nixlore.dev>
References: <51842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51842#issuecomment-487319912
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What seems to happen, is that since this patch added `--destdir $GEM_HOME`, `bundler/setup` cannot be found when required. In my use case, it's for standard `bundle install` imperative use when working on a ruby codebase. It seems to also affect `bundlerEnv`, at least according to #54303, where @immae found the same cause to the issue.

This seems to have been caused by how gems are installed into what looks like [an incorrectly nested absolute path](https://gist.github.com/samueldr/aff578283e627b5befcadee5cf909cb6):

```diff
-result/lib/ruby/gems/2.5.0/gems/bundler-1.16.2
+result/lib/ruby/gems/2.5.0/nix/store/rwp5fpzqssf5m9dzbgbwsfgdzw8xajra-ruby-2.5.5/lib/ruby/gems/2.5.0/nix/store/rwp5fpzqssf5m9dzbgbwsfgdzw8xajra-ruby-2.5.5/lib/ruby/gems/2.5.0/specifications/gems/bundler-1.16.2
```
