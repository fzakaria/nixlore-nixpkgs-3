From: "vincentbernat" <vincentbernat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rake: associated Gem is not exposed
Date: Thu, 30 Jan 2020 21:40:06 +0000
Message-ID: <78900.c580472833@nixpkgs.nixlore.dev>
In-Reply-To: <78900@nixpkgs.nixlore.dev>
References: <78900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78900#issuecomment-580472833
X-GitHub-Login: vincentbernat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your input! I thought I had already tried to do that, but I've always left `ruby.devEnv` in `buildInputs` and in this case, this doesn't work. With `nix-shell`:

```console
$ nix-shell -p ruby.devEnv 'ruby.withPackages (p: [ p.rake ])' --run 'ruby -rrake -e "p Rake::VERSION"'
Traceback (most recent call last):
        1: from /nix/store/c1y1h2qw06sql1vlwxixkqk9fpw33a8s-ruby-2.6.5/lib/ruby/2.6.0/rubygems/core_ext/kernel_require.rb:92:in `require'
/nix/store/c1y1h2qw06sql1vlwxixkqk9fpw33a8s-ruby-2.6.5/lib/ruby/2.6.0/rubygems/core_ext/kernel_require.rb:92:in `require': cannot load such file -- rake (LoadError)
```

How to install gems when using `ruby.devEnv`?

Thanks!
