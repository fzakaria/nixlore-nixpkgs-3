From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Redmine service fails to start
Date: Tue, 08 Dec 2015 22:08:49 +0000
Message-ID: <11560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11560
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On nixos-unstable channel as of today. (Testing Redmine in NixOS for the first time.)

configuration.nix snippet:
``` nix
  services = {
    redmine.enable = true;
    redmine.databasePassword = "mypassword";
    postgresql.enable = true;
    postgresql.package = pkgs.postgresql;
  };
```
Journal output:
```
systemd[1]: Starting redmine.service...
redmine-pre-start[10288]: Please configure your config/database.yml first
redmine-pre-start[10288]: rake aborted!
redmine-pre-start[10288]: Gem::LoadError: You have already activated rake 10.4.2, but your Gemfile requires rake 10.1.1. Prepending `bundle exec` to your command may solve this.
redmine-pre-start[10288]: /nix/store/8nk4d5ks8q5as7af20jc5mrij1g10a5q-bundler-1.10.6/lib/ruby/gems/2.2.2/gems/bundler-1.10.6/lib/bundler/runtime.rb:34:in `block in setup'
redmine-pre-start[10288]: /nix/store/8nk4d5ks8q5as7af20jc5mrij1g10a5q-bundler-1.10.6/lib/ruby/gems/2.2.2/gems/bundler-1.10.6/lib/bundler/runtime.rb:19:in `setup'
redmine-pre-start[10288]: /nix/store/8nk4d5ks8q5as7af20jc5mrij1g10a5q-bundler-1.10.6/lib/ruby/gems/2.2.2/gems/bundler-1.10.6/lib/bundler.rb:127:in `setup'
redmine-pre-start[10288]: /nix/store/8nk4d5ks8q5as7af20jc5mrij1g10a5q-bundler-1.10.6/lib/ruby/gems/2.2.2/gems/bundler-1.10.6/lib/bundler/setup.rb:18:in `<top (required)>'
redmine-pre-start[10288]: /nix/store/w337k0r0r0n73dfgnbj9xn3cjvkvvc77-redmine-2.5.2/share/redmine/config/boot.rb:6:in `<top (required)>'
redmine-pre-start[10288]: /nix/store/w337k0r0r0n73dfgnbj9xn3cjvkvvc77-redmine-2.5.2/share/redmine/config/application.rb:1:in `<top (required)>'
redmine-pre-start[10288]: /nix/store/w337k0r0r0n73dfgnbj9xn3cjvkvvc77-redmine-2.5.2/share/redmine/Rakefile:5:in `<top (required)>'
redmine-pre-start[10288]: LoadError: cannot load such file -- bundler/setup
redmine-pre-start[10288]: /nix/store/w337k0r0r0n73dfgnbj9xn3cjvkvvc77-redmine-2.5.2/share/redmine/config/boot.rb:6:in `<top (required)>'
redmine-pre-start[10288]: /nix/store/w337k0r0r0n73dfgnbj9xn3cjvkvvc77-redmine-2.5.2/share/redmine/config/application.rb:1:in `<top (required)>'
redmine-pre-start[10288]: /nix/store/w337k0r0r0n73dfgnbj9xn3cjvkvvc77-redmine-2.5.2/share/redmine/Rakefile:5:in `<top (required)>'
redmine-pre-start[10288]: (See full trace by running task with --trace)
systemd[1]: redmine.service: Control process exited, code=exited status=1
systemd[1]: Failed to start redmine.service.
systemd[1]: redmine.service: Unit entered failed state.
systemd[1]: redmine.service: Failed with result 'exit-code'.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11560
