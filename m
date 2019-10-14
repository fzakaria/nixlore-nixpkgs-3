From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Mon, 14 Oct 2019 05:16:23 +0000
Message-ID: <60788.rc334328261@nixpkgs.nixlore.dev>
In-Reply-To: <60788.rc319766691@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.rc319766691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r334328261
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/default.nix b/pkgs/servers/mastodon/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    ln -s ${mastodon-assets}/public/packs public/packs
> +
> +    for b in $(ls ${mastodon-gems}/bin/)
> +    do
> +      rm -f bin/$b
> +      ln -s ${mastodon-gems}/bin/$b bin/$b
> +    done
> +

> The executables in Mastodon's `bin` directory are scripts with `/usr/bin/env ruby` shebangs which load configuration from elsewhere in the source tree before doing whatever it is they do. It seems unlikely that overwriting them with executables from the bundled environment is going to work correctly. I suggest:
> 
> ```
>     for b in $(ls ${mastodon-gems}/bin/)
>     do
>       if [ -f bin/$b ]; then
>         sed -i 's#/usr/bin/env ruby#${mastodon-gems.wrappedRuby}/bin/ruby#g' bin/$b
>       else
>         ln -s ${mastodon-gems}/bin/$b bin/$b
>       fi
>     done
> ```

Even with this, tootctl fails with
```
Could not find rake-12.3.3 in any of the sources
Run `bundle install` to install missing gems.
```
To make tootctl work I had to combine the first few lines of one of the ruby scripts in mastodon-gems/bin/ with the tootctl script:

```
#!/nix/store/jcamgkl7k805gzvw8v5h9fsxi2nidqnv-ruby-2.6.5/bin/ruby

ENV["BUNDLE_GEMFILE"] = "/nix/store/fwpr79frmm1iiz4nr057fxqgi3j82kns-gemfile-and-lockfile/Gemfile"
ENV["BUNDLE_PATH"] = "/nix/store/bg5mkks6rq2imp792yyz3zbkgiz6cwyf-mastodon-gems/lib/ruby/gems/2.6.0"
ENV['BUNDLE_FROZEN'] = '1'

Gem.use_paths("/nix/store/dpwih2mskka72049rypw539xg6ih2zqn-bundler-1.17.3/lib/ruby/gems/2.6.0", ENV["GEM_PATH"])

APP_PATH = File.expand_path('/nix/store/8x81l89rc9wz6i6qbj0pw4352safwwsn-mastodon-3.0.1/config/application', __dir__)
require_relative '/nix/store/8x81l89rc9wz6i6qbj0pw4352safwwsn-mastodon-3.0.1/config/boot'
require_relative '/nix/store/8x81l89rc9wz6i6qbj0pw4352safwwsn-mastodon-3.0.1/lib/cli'
Mastodon::CLI.start(ARGV)
```
