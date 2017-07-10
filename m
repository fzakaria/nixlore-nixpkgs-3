From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gitlab: 8.17.6 -> 9.4.5
Date: Mon, 10 Jul 2017 10:27:57 +0000
Message-ID: <27159.c314067580@nixpkgs.nixlore.dev>
In-Reply-To: <27159@nixpkgs.nixlore.dev>
References: <27159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27159#issuecomment-314067580
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that I found out this PR doesn't actually work. When I did the commits, I was working off of an older version of nixos (https://github.com/NixOS/nixpkgs/commit/048114eb4f7). When I rebased my work on current master and then tried to start the service, I got the following error
```
Jul 07 18:57:14 seed-up.io gitlab-pre-start[14089]: bundler: failed to load command: rake (/nix/store/dqk5yf0lyf6cpm71bg1lsdqb3n85a9gg-gitlab/lib/ruby/gems/2.3.0/bin/rake)
Jul 07 18:57:14 seed-up.io gitlab-pre-start[14089]: Bundler::GemNotFound: Could not find mysql2-0.3.20 in any of the sources
Jul 07 18:57:14 seed-up.io gitlab-pre-start[14089]:   /nix/store/49i87qj3lrjyn38c99bc0fd7f9a8gsbs-bundler-1.15.1/lib/ruby/gems/2.3.0/gems/bundler-1.15.1/lib/bundler/spec_set.rb:87:in `block in materialize'
Jul 07 18:57:14 seed-up.io gitlab-pre-start[14089]:   /nix/store/49i87qj3lrjyn38c99bc0fd7f9a8gsbs-bundler-1.15.1/lib/ruby/gems/2.3.0/gems/bundler-1.15.1/lib/bundler/spec_set.rb:81:in `map!'
Jul 07 18:57:14 seed-up.io gitlab-pre-start[14089]:   /nix/store/49i87qj3lrjyn38c99bc0fd7f9a8gsbs-bundler-1.15.1/lib/ruby/gems/2.3.0/gems/bundler-1.15.1/lib/bundler/spec_set.rb:81:in `materialize'
Jul 07 18:57:14 seed-up.io gitlab-pre-start[14089]:   /nix/store/49i87qj3lrjyn38c99bc0fd7f9a8gsbs-bundler-1.15.1/lib/ruby/gems/2.3.0/gems/bundler-1.15.1/lib/bundler/definition.rb:159:in `specs'
Jul 07 18:57:14 seed-up.io gitlab-pre-start[14089]:   /nix/store/49i87qj3lrjyn38c99bc0fd7f9a8gsbs-bundler-1.15.1/lib/ruby/gems/2.3.0/gems/bundler-1.15.1/lib/bundler/definition.rb:218:in `specs_for'
Jul 07 18:57:14 seed-up.io gitlab-pre-start[14089]:   /nix/store/49i87qj3lrjyn38c99bc0fd7f9a8gsbs-bundler-1.15.1/lib/ruby/gems/2.3.0/gems/bundler-1.15.1/lib/bundler/definition.rb:207:in `requested_specs'
Jul 07 18:57:14 seed-up.io gitlab-pre-start[14089]:   /nix/store/49i87qj3lrjyn38c99bc0fd7f9a8gsbs-bundler-1.15.1/lib/ruby/gems/2.3.0/gems/bundler-1.15.1/lib/bundler/runtime.rb:109:in `block in definition_method'
Jul 07 18:57:14 seed-up.io gitlab-pre-start[14089]:   /nix/store/49i87qj3lrjyn38c99bc0fd7f9a8gsbs-bundler-1.15.1/lib/ruby/gems/2.3.0/gems/bundler-1.15.1/lib/bundler/runtime.rb:21:in `setup'
Jul 07 18:57:14 seed-up.io gitlab-pre-start[14089]:   /nix/store/49i87qj3lrjyn38c99bc0fd7f9a8gsbs-bundler-1.15.1/lib/ruby/gems/2.3.0/gems/bundler-1.15.1/lib/bundler.rb:101:in `setup'
Jul 07 18:57:14 seed-up.io gitlab-pre-start[14089]:   /nix/store/49i87qj3lrjyn38c99bc0fd7f9a8gsbs-bundler-1.15.1/lib/ruby/gems/2.3.0/gems/bundler-1.15.1/lib/bundler/setup.rb:20:in `<top (required)>'
```
I haven't yet gotten the time to figure out why bundler couldn't find the gems. It seems like it can't find any of them. I guess something changed in how ruby/bundler is handled between march and today.

So this PR shouldn't be merged in the meantime :)
