From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby: --disable-rubygems for baseruby
Date: Sun, 19 May 2019 12:55:15 +0000
Message-ID: <61684.c493754647@nixpkgs.nixlore.dev>
In-Reply-To: <61684@nixpkgs.nixlore.dev>
References: <61684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61684#issuecomment-493754647
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, May 18, 2019 at 03:53:41PM -0700, Samuel Dionne-Riel wrote:
> Hmm, having an issue. Ruby 2.6's native `bundler` apparently doesn't play well with that change.
>
> [Repro](https://gist.github.com/samueldr/e9a12642e240726621a3a006c0bde324)
>
> ```
> ~/tmp/tmp/repro $ nix-build --keep-going -I nixpkgs=/Users/samuel/tmp/nixpkgs/nixpkgs-PR61684
> these derivations will be built:
>   /nix/store/qkn0f4hiqkii9j11xnk4kjrw5mgjc4x9-test-with-ruby_2_6.drv
> building '/nix/store/qkn0f4hiqkii9j11xnk4kjrw5mgjc4x9-test-with-ruby_2_6.drv' on 'ssh://samuel@duffman'...
> ruby 2.6.3p62 (2019-04-16) [x86_64-linux]
> `/homeless-shelter` is not a directory.
> Bundler will use `/build/bundler/home/unknown' as your home directory temporarily.
> Bundler version 1.17.2
> /nix/store/s7x3gaf88bbi7p647jpbrbc29249f65m-ruby-2.6.3/lib/ruby/site_ruby/2.6.0/rubygems.rb:283:in `find_spec_for_exe': can't find gem bundler (>= 0.a) with executable bundler (Gem::GemNotFoundException)
>         from /nix/store/s7x3gaf88bbi7p647jpbrbc29249f65m-ruby-2.6.3/lib/ruby/site_ruby/2.6.0/rubygems.rb:302:in `activate_bin_path'
>         from /nix/store/s7x3gaf88bbi7p647jpbrbc29249f65m-ruby-2.6.3/bin/bundler:23:in `<main>'
> builder for '/nix/store/qkn0f4hiqkii9j11xnk4kjrw5mgjc4x9-test-with-ruby_2_6.drv' failed with exit code 1
> error: build of '/nix/store/qkn0f4hiqkii9j11xnk4kjrw5mgjc4x9-test-with-ruby_2_6.drv' on 'ssh://samuel@duffman' failed: builder for '/nix/store/qkn0f4hiqkii9j11xnk4kjrw5mgjc4x9-test-with-ruby_2_6.drv' failed with exit code 1
> builder for '/nix/store/qkn0f4hiqkii9j11xnk4kjrw5mgjc4x9-test-with-ruby_2_6.drv' failed with exit code 1
> error: build of '/nix/store/qkn0f4hiqkii9j11xnk4kjrw5mgjc4x9-test-with-ruby_2_6.drv' failed
> ```
>
> The PATH order here matters. The other way around `bundler` comes from `ruby_2_6`. This means that if an end-user with `ruby_2_6` could have a different bundler than expected. Additionally, I think the bundler shipped with ruby should work, otherwise it seems weird to me.

As far as I can tell, this is only an issue with the `bundler'
executable, which is designed to just be a convenience alias for
`bundle', which is the command referred to in the documentation, etc.

I don't know how much of an issue it is that this doesn't work? I
wouldn't even have thought to test it. But maybe other people have come
to rely on it?
