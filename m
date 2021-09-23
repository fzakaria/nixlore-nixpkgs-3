From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] htmlbeautifier: init at 1.3.1
Date: Thu, 23 Sep 2021 15:23:16 +0000
Message-ID: <87928.c925917307@nixpkgs.nixlore.dev>
In-Reply-To: <87928@nixpkgs.nixlore.dev>
References: <87928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87928#issuecomment-925917307
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error when testing the binary:
```
(ins)[nix-shell:~/.cache/nixpkgs-review/pr-87928]$ ./results/htmlbeautifier/bin/htmlbeautifier --help
Traceback (most recent call last):
        3: from ./results/htmlbeautifier/bin/htmlbeautifier:19:in `<main>'
        2: from /nix/store/w25m3pyvypghdi0shx1lg6z1d4g5lhz0-bundler-2.2.24/lib/ruby/gems/2.7.0/gems/bundler-2.2.24/lib/bundler.rb:149:in `setup'
        1: from /nix/store/w25m3pyvypghdi0shx1lg6z1d4g5lhz0-bundler-2.2.24/lib/ruby/gems/2.7.0/gems/bundler-2.2.24/lib/bundler/runtime.rb:13:in `setup'
/nix/store/w25m3pyvypghdi0shx1lg6z1d4g5lhz0-bundler-2.2.24/lib/ruby/gems/2.7.0/gems/bundler-2.2.24/lib/bundler/definition.rb:426:in `ensure_equivalent_gemfile_and_lockfile': You are trying to install in deployment mode after changing (Bundler::ProductionError)
your Gemfile. Run `bundle install` elsewhere and add the
updated ../../../../../nix/store/csw60zvq0rlf0494k86a598hyrh1jjl8-gemfile-and-lockfile/Gemfile.lock to version control.

If this is a development machine, remove the /nix/store/csw60zvq0rlf0494k86a598hyrh1jjl8-gemfile-and-lockfile/Gemfile freeze
by running ``.

The list of sources changed

You have added to the Gemfile:
* source: locally installed gems
```
