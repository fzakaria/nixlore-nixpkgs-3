From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jekyll package broken, also wont build from ruby gems
Date: Fri, 28 Apr 2017 09:32:00 +0000
Message-ID: <25282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25282
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

**Package:** nixos.jekyll, jekyll-3.0.1

The jekyll packages broken currently on nixos, and to make matters worse i can't build it using ruby gems either.

### Steps to reproduce

After installing it from nix and attempting to run it I get the error:
```
jekyll build                                    john@atom
Configuration file: /home/john/Workspace/Blog/ramsdenj.com/_config.yml
/nix/store/i665j98js86xgdf0a9i5p8p5rmzh254i-jekyll-3.0.1/lib/ruby/gems/2.2.0/gems/jekyll-3.0.1/lib/jekyll/plugin_manager.rb:30:in `require': cannot load such file -- jekyll-redirect-from (LoadError)
        from /nix/store/i665j98js86xgdf0a9i5p8p5rmzh254i-jekyll-3.0.1/lib/ruby/gems/2.2.0/gems/jekyll-3.0.1/lib/jekyll/plugin_manager.rb:30:in `block in require_gems'
        from /nix/store/i665j98js86xgdf0a9i5p8p5rmzh254i-jekyll-3.0.1/lib/ruby/gems/2.2.0/gems/jekyll-3.0.1/lib/jekyll/plugin_manager.rb:27:in `each'
        from /nix/store/i665j98js86xgdf0a9i5p8p5rmzh254i-jekyll-3.0.1/lib/ruby/gems/2.2.0/gems/jekyll-3.0.1/lib/jekyll/plugin_manager.rb:27:in `require_gems'
        from /nix/store/i665j98js86xgdf0a9i5p8p5rmzh254i-jekyll-3.0.1/lib/ruby/gems/2.2.0/gems/jekyll-3.0.1/lib/jekyll/plugin_manager.rb:19:in `conscientious_require'
        from /nix/store/i665j98js86xgdf0a9i5p8p5rmzh254i-jekyll-3.0.1/lib/ruby/gems/2.2.0/gems/jekyll-3.0.1/lib/jekyll/site.rb:97:in `setup'
        from /nix/store/i665j98js86xgdf0a9i5p8p5rmzh254i-jekyll-3.0.1/lib/ruby/gems/2.2.0/gems/jekyll-3.0.1/lib/jekyll/site.rb:49:in `initialize'
        from /nix/store/i665j98js86xgdf0a9i5p8p5rmzh254i-jekyll-3.0.1/lib/ruby/gems/2.2.0/gems/jekyll-3.0.1/lib/jekyll/commands/build.rb:30:in `new'
        from /nix/store/i665j98js86xgdf0a9i5p8p5rmzh254i-jekyll-3.0.1/lib/ruby/gems/2.2.0/gems/jekyll-3.0.1/lib/jekyll/commands/build.rb:30:in `process'
        from /nix/store/i665j98js86xgdf0a9i5p8p5rmzh254i-jekyll-3.0.1/lib/ruby/gems/2.2.0/gems/jekyll-3.0.1/lib/jekyll/commands/build.rb:18:in `block (2 levels) in init_with_program'
        from /nix/store/i665j98js86xgdf0a9i5p8p5rmzh254i-jekyll-3.0.1/lib/ruby/gems/2.2.0/gems/mercenary-0.3.5/lib/mercenary/command.rb:220:in `call'
        from /nix/store/i665j98js86xgdf0a9i5p8p5rmzh254i-jekyll-3.0.1/lib/ruby/gems/2.2.0/gems/mercenary-0.3.5/lib/mercenary/command.rb:220:in `block in execute'
        from /nix/store/i665j98js86xgdf0a9i5p8p5rmzh254i-jekyll-3.0.1/lib/ruby/gems/2.2.0/gems/mercenary-0.3.5/lib/mercenary/command.rb:220:in `each'
        from /nix/store/i665j98js86xgdf0a9i5p8p5rmzh254i-jekyll-3.0.1/lib/ruby/gems/2.2.0/gems/mercenary-0.3.5/lib/mercenary/command.rb:220:in `execute'
        from /nix/store/i665j98js86xgdf0a9i5p8p5rmzh254i-jekyll-3.0.1/lib/ruby/gems/2.2.0/gems/mercenary-0.3.5/lib/mercenary/program.rb:42:in `go'
        from /nix/store/i665j98js86xgdf0a9i5p8p5rmzh254i-jekyll-3.0.1/lib/ruby/gems/2.2.0/gems/mercenary-0.3.5/lib/mercenary.rb:19:in `program'
        from /nix/store/i665j98js86xgdf0a9i5p8p5rmzh254i-jekyll-3.0.1/lib/ruby/gems/2.2.0/gems/jekyll-3.0.1/bin/jekyll:17:in `<top (required)>'
        from /run/current-system/sw/bin/jekyll:18:in `load'
        from /run/current-system/sw/bin/jekyll:18:in `<main>'
```
When I do attempt to install it from ruby gems I get a build problem saying I'm missing zlib. I tried installing it but continue to get the error.

## Technical details

* System: (NixOS: 17.03.928.69d9061908 (Gorilla))
* Nix version: (nix-env (Nix) 1.11.8)
* Nixpkgs version: ("17.03.928.69d9061908")

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25282
