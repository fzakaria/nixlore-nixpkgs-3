From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 2.2.3 -> 2.2.5
Date: Wed, 31 Jul 2019 12:59:43 +0000
Message-ID: <64302.c516837953@nixpkgs.nixlore.dev>
In-Reply-To: <64302@nixpkgs.nixlore.dev>
References: <64302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64302#issuecomment-516837953
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I can explain it a bit later, a working version is at: https://github.com/manveru/nixpkgs/commit/c2b5d07e6126202c342e7d8b53e5b283a9064d52 for now
You basically have to make a `Gemfile` because bundix doesn't support the `gemspec` method yet. It looks like this:
```
# frozen_string_literal: true

source 'https://rubygems.org' do
  gem 'bcrypt_pbkdf', '~> 1.0.0'
  gem 'childprocess', '~> 0.6.0'
  gem 'ed25519', '~> 1.2.4'
  gem 'erubis', '~> 2.7.0'
  gem 'hashicorp-checkpoint', '~> 0.1.5'
  gem 'i18n', '~> 1.1.1'
  gem 'listen', '~> 3.1.5'
  gem 'log4r', '~> 1.1.9', '< 1.1.11'
  gem 'net-scp', '~> 1.2.0'
  gem 'net-sftp', '~> 2.1'
  gem 'net-ssh', '~> 5.1.0'
  gem 'rb-kqueue', '~> 0.2.0'
  gem 'rest-client', '>= 1.6.0', '< 3.0'
  gem 'ruby_dep', '<= 1.3.1'
  gem 'rubyzip', '~> 1.2.2'
  gem 'vagrant-spec', git: 'https://github.com/hashicorp/vagrant-spec.git'
  gem 'vagrant_cloud', '~> 2.0.2'
  gem 'wdm', '~> 0.1.0'
  gem 'winrm', '~> 2.1'
  gem 'winrm-elevated', '~> 1.1'
  gem 'winrm-fs', '~> 1.0'
end
```
is taken from the dependencies in the Gemfile and gemspec files in the vagrant repo.
Then you can run `nix-shell --pure -p bundler bundix git --run 'bundle lock && bundix'` to generate the `gemspec.nix`.
