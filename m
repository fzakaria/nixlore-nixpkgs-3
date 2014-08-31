From: "aflatter" <aflatter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Pleasant Ruby support
Date: Sun, 31 Aug 2014 17:39:15 +0000
Message-ID: <3491.c53995208@nixpkgs.nixlore.dev>
In-Reply-To: <3491@nixpkgs.nixlore.dev>
References: <3491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3491#issuecomment-53995208
X-GitHub-Login: aflatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Here's my changes](https://github.com/aflatter/nixpkgs/compare/pleasant-ruby), sorry for the big commit. Using my branch, I managed to install all gem dependencies of [Huginn](https://github.com/cantino/huginn). First, I use [bundix.rb](https://gist.github.com/aflatter/5ab21c9b032f84c27361) to produce a Nix expression that provides all the data necessary to install the gems. There's no derivations yet (just a simple attrset) as I ran into issues with changing dependencies in the fix phase. Then, I use `importGems` to load the gem descriptions and turn them into derivations. For simplicity reasons, I removed all common gems from `gems.nix`.

I'd love to get some input on this approach!

Open Issues:
- [ ] Support fetching gems from git repositories (`bundix.rb` has to provide all the necessary information, then `gems.nix` can be changed to use it)
- [ ] Decide whether `buildRubyGem` should really use `--ignore-dependencies`. Having a derivation for each gem does make sense, but then we need to read the gemspec and generate derivations for all dependencies too.
- [ ] Should `bundix.rb` (or whatever the name will be) be bundled with nixpkgs? This way we could use Hydra to make sure it works with `HEAD`.
