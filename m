From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jekyll build can't find jekyll-gist
Date: Sat, 28 Jan 2017 20:13:18 +0000
Message-ID: <22238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22238
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to use the program `jekyll` to build some websites, but i don't know how i can make jekyll find other libraries.
```
$ nix-env -iA nixos.ruby_2_2
$ nix-env -i '.*jekyll.*'
$ gem install jekyll-gist  jekyll-sitemap jekyll-paginate
$ jekyll build
Configuration file: /home/toogley/src/neomutt.github.io/_config.yml
/nix/store/fqmibdyxg8pph4wwircdhn1s0ix0bnag-jekyll-3.0.1/lib/ruby/gems/2.2.0/gems/jekyll-3.0.1/lib/jekyll/plugin_manager.rb:30:in `require': cannot load such file -- jekyll-gist (LoadError)
	from /nix/store/fqmibdyxg8pph4wwircdhn1s0ix0bnag-jekyll-3.0.1/lib/ruby/gems/2.2.0/gems/jekyll-3.0.1/lib/jekyll/plugin_manager.rb:30:in `block in require_gems'
	from /nix/store/fqmibdyxg8pph4wwircdhn1s0ix0bnag-jekyll-3.0.1/lib/ruby/gems/2.2.0/gems/jekyll-3.0.1/lib/jekyll/plugin_manager.rb:27:in `each'
	from /nix/store/fqmibdyxg8pph4wwircdhn1s0ix0bnag-jekyll-3.0.1/lib/ruby/gems/2.2.0/gems/jekyll-3.0.1/lib/jekyll/plugin_manager.rb:27:in `require_gems'
	from /nix/store/fqmibdyxg8pph4wwircdhn1s0ix0bnag-jekyll-3.0.1/lib/ruby/gems/2.2.0/gems/jekyll-3.0.1/lib/jekyll/plugin_manager.rb:19:in `conscientious_require'
	from /nix/store/fqmibdyxg8pph4wwircdhn1s0ix0bnag-jekyll-3.0.1/lib/ruby/gems/2.2.0/gems/jekyll-3.0.1/lib/jekyll/site.rb:97:in `setup'
	from /nix/store/fqmibdyxg8pph4wwircdhn1s0ix0bnag-jekyll-3.0.1/lib/ruby/gems/2.2.0/gems/jekyll-3.0.1/lib/jekyll/site.rb:49:in `initialize'
	from /nix/store/fqmibdyxg8pph4wwircdhn1s0ix0bnag-jekyll-3.0.1/lib/ruby/gems/2.2.0/gems/jekyll-3.0.1/lib/jekyll/commands/build.rb:30:in `new'
	from /nix/store/fqmibdyxg8pph4wwircdhn1s0ix0bnag-jekyll-3.0.1/lib/ruby/gems/2.2.0/gems/jekyll-3.0.1/lib/jekyll/commands/build.rb:30:in `process'
	from /nix/store/fqmibdyxg8pph4wwircdhn1s0ix0bnag-jekyll-3.0.1/lib/ruby/gems/2.2.0/gems/jekyll-3.0.1/lib/jekyll/commands/build.rb:18:in `block (2 levels) in init_with_program'
	from /nix/store/fqmibdyxg8pph4wwircdhn1s0ix0bnag-jekyll-3.0.1/lib/ruby/gems/2.2.0/gems/mercenary-0.3.5/lib/mercenary/command.rb:220:in `call'
	from /nix/store/fqmibdyxg8pph4wwircdhn1s0ix0bnag-jekyll-3.0.1/lib/ruby/gems/2.2.0/gems/mercenary-0.3.5/lib/mercenary/command.rb:220:in `block in execute'
	from /nix/store/fqmibdyxg8pph4wwircdhn1s0ix0bnag-jekyll-3.0.1/lib/ruby/gems/2.2.0/gems/mercenary-0.3.5/lib/mercenary/command.rb:220:in `each'
	from /nix/store/fqmibdyxg8pph4wwircdhn1s0ix0bnag-jekyll-3.0.1/lib/ruby/gems/2.2.0/gems/mercenary-0.3.5/lib/mercenary/command.rb:220:in `execute'
	from /nix/store/fqmibdyxg8pph4wwircdhn1s0ix0bnag-jekyll-3.0.1/lib/ruby/gems/2.2.0/gems/mercenary-0.3.5/lib/mercenary/program.rb:42:in `go'
	from /nix/store/fqmibdyxg8pph4wwircdhn1s0ix0bnag-jekyll-3.0.1/lib/ruby/gems/2.2.0/gems/mercenary-0.3.5/lib/mercenary.rb:19:in `program'
	from /nix/store/fqmibdyxg8pph4wwircdhn1s0ix0bnag-jekyll-3.0.1/lib/ruby/gems/2.2.0/gems/jekyll-3.0.1/bin/jekyll:17:in `<top (required)>'
	from /home/toogley/.nix-profile/bin/jekyll:18:in `load'
	from /home/toogley/.nix-profile/bin/jekyll:18:in `<main>'
```
(using sudo for installing the gems also doesn't help)

## Technical details

* System: `16.09.1587.b186574 (Flounder)`
* Nix version: `nix-env (Nix) 1.11.6`
* Nixpkgs version: `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22238
