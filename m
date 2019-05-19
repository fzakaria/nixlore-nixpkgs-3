From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby: --disable-rubygems for baseruby
Date: Sun, 19 May 2019 23:41:35 +0000
Message-ID: <61684.c493802187@nixpkgs.nixlore.dev>
In-Reply-To: <61684@nixpkgs.nixlore.dev>
References: <61684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61684#issuecomment-493802187
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current behaviour (as of the tip of this branch), which is that a Ruby elsewhere in the environment does not affect an application just because it happens to be written in Ruby, is desirable in almost all cases. The problem is just that, with Bundler, we actually want the exact opposite behaviour — it should use whatever Ruby is in the environment.

In the cases @samueldr has found where this works, it works because of a Bundler executable bundled with Ruby that finds and executes Bundler from Ruby’s LOAD_PATH. In these cases, Ruby and Bundler both have `bundle` executables, and the Ruby one wins purely by having a Nix store path that beats Bundler’s alphabetically. When run, assuming Bundler is loaded after Ruby (in arguments to `nix-shell`, for example), Ruby’s Bundler executable will load Bundler from the Bundler derivation, not from the Ruby one. This produces the desirable behaviour.

To have this work perfectly, we would need a way to ensure that `nix-shell -p ruby_2_3 bundler` put Ruby’s Bundler executable first in PATH, but set RUBYLIB with the Bundler derivation’s lib directory.
