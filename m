From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create a package for Rubinius.
Date: Tue, 09 Jul 2019 10:09:44 +0000
Message-ID: <64457.c509581261@nixpkgs.nixlore.dev>
In-Reply-To: <64457@nixpkgs.nixlore.dev>
References: <64457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64457#issuecomment-509581261
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My `Gemfile` is just 

```ruby
source 'https://rubygems.org' do
  gem 'rake'
end
```

I then run `nix-shell -p bundler bundix --run 'bundle lock && bundix'`.
There's no need for the `rubinius` gem to be used, afaict since it's all already part of the tarball.
