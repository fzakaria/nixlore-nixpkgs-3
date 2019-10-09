From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Oxidized crashes on startup when using gitcrypt as output method
Date: Wed, 09 Oct 2019 08:16:29 +0000
Message-ID: <70838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70838
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Oxidized crashes on startup when using gitcrypt as output method. It works with any other output method (including git). I think this is because there is a missing dependency (gem git). This is not triggered when using output git because it relies on rugged (which is in the Gemfile.lock) rather than git.

**To Reproduce**
Steps to reproduce the behavior:
1. Configure oxidized to use gitcrypt, e.g.:
```
output:
  default: gitcrypt
  gitcrypt:
    user: oxidized
    email: mail@example.com
    repo: "/var/lib/oxidized/repo"
```
2. Start oxidized
3. Crash
```
I, [2019-10-08T13:05:36.698992 #17955]  INFO -- : Oxidized starting, running as pid 17955
I, [2019-10-08T13:05:36.699843 #17955]  INFO -- : lib/oxidized/nodes.rb: Loading nodes
F, [2019-10-08T13:05:36.794548 #17955] FATAL -- : Oxidized crashed, crashfile written in /var/lib/oxidized/.config/oxidized/crash
```
Crash file says:
```
--------------------------------------------------
2019-10-08 13:05:36 UTC
git not found: sudo gem install git [Oxidized::OxidizedError]
--------------------------------------------------
/nix/store/a7l62nsy8472d0l68n21jsijhgi0g6an-ruby2.6.4-oxidized-0.26.3/lib/ruby/gems/2.6.0/gems/oxidized-0.26.3/lib/oxidized/output/gitcrypt.rb:7:in `rescue in <class:GitCrypt>'
/nix/store/a7l62nsy8472d0l68n21jsijhgi0g6an-ruby2.6.4-oxidized-0.26.3/lib/ruby/gems/2.6.0/gems/oxidized-0.26.3/lib/oxidized/output/gitcrypt.rb:4:in `<class:GitCrypt>'
/nix/store/a7l62nsy8472d0l68n21jsijhgi0g6an-ruby2.6.4-oxidized-0.26.3/lib/ruby/gems/2.6.0/gems/oxidized-0.26.3/lib/oxidized/output/gitcrypt.rb:2:in `<module:Oxidized>'
/nix/store/a7l62nsy8472d0l68n21jsijhgi0g6an-ruby2.6.4-oxidized-0.26.3/lib/ruby/gems/2.6.0/gems/oxidized-0.26.3/lib/oxidized/output/gitcrypt.rb:1:in `<top (required)>'
/nix/store/a7l62nsy8472d0l68n21jsijhgi0g6an-ruby2.6.4-oxidized-0.26.3/lib/ruby/gems/2.6.0/gems/oxidized-0.26.3/lib/oxidized/manager.rb:9:in `require'
/nix/store/a7l62nsy8472d0l68n21jsijhgi0g6an-ruby2.6.4-oxidized-0.26.3/lib/ruby/gems/2.6.0/gems/oxidized-0.26.3/lib/oxidized/manager.rb:9:in `load'
/nix/store/a7l62nsy8472d0l68n21jsijhgi0g6an-ruby2.6.4-oxidized-0.26.3/lib/ruby/gems/2.6.0/gems/oxidized-0.26.3/lib/oxidized/manager.rb:60:in `loader'
/nix/store/a7l62nsy8472d0l68n21jsijhgi0g6an-ruby2.6.4-oxidized-0.26.3/lib/ruby/gems/2.6.0/gems/oxidized-0.26.3/lib/oxidized/manager.rb:39:in `add_output'
/nix/store/a7l62nsy8472d0l68n21jsijhgi0g6an-ruby2.6.4-oxidized-0.26.3/lib/ruby/gems/2.6.0/gems/oxidized-0.26.3/lib/oxidized/node.rb:162:in `resolve_output'
/nix/store/a7l62nsy8472d0l68n21jsijhgi0g6an-ruby2.6.4-oxidized-0.26.3/lib/ruby/gems/2.6.0/gems/oxidized-0.26.3/lib/oxidized/node.rb:24:in `initialize'
/nix/store/a7l62nsy8472d0l68n21jsijhgi0g6an-ruby2.6.4-oxidized-0.26.3/lib/ruby/gems/2.6.0/gems/oxidized-0.26.3/lib/oxidized/nodes.rb:21:in `new'
/nix/store/a7l62nsy8472d0l68n21jsijhgi0g6an-ruby2.6.4-oxidized-0.26.3/lib/ruby/gems/2.6.0/gems/oxidized-0.26.3/lib/oxidized/nodes.rb:21:in `block (2 levels) in load'
/nix/store/a7l62nsy8472d0l68n21jsijhgi0g6an-ruby2.6.4-oxidized-0.26.3/lib/ruby/gems/2.6.0/gems/oxidized-0.26.3/lib/oxidized/nodes.rb:16:in `each'
/nix/store/a7l62nsy8472d0l68n21jsijhgi0g6an-ruby2.6.4-oxidized-0.26.3/lib/ruby/gems/2.6.0/gems/oxidized-0.26.3/lib/oxidized/nodes.rb:16:in `block in load'
/nix/store/a7l62nsy8472d0l68n21jsijhgi0g6an-ruby2.6.4-oxidized-0.26.3/lib/ruby/gems/2.6.0/gems/oxidized-0.26.3/lib/oxidized/nodes.rb:130:in `synchronize'
/nix/store/a7l62nsy8472d0l68n21jsijhgi0g6an-ruby2.6.4-oxidized-0.26.3/lib/ruby/gems/2.6.0/gems/oxidized-0.26.3/lib/oxidized/nodes.rb:130:in `with_lock'
/nix/store/a7l62nsy8472d0l68n21jsijhgi0g6an-ruby2.6.4-oxidized-0.26.3/lib/ruby/gems/2.6.0/gems/oxidized-0.26.3/lib/oxidized/nodes.rb:10:in `load'
/nix/store/a7l62nsy8472d0l68n21jsijhgi0g6an-ruby2.6.4-oxidized-0.26.3/lib/ruby/gems/2.6.0/gems/oxidized-0.26.3/lib/oxidized/nodes.rb:125:in `initialize'
/nix/store/a7l62nsy8472d0l68n21jsijhgi0g6an-ruby2.6.4-oxidized-0.26.3/lib/ruby/gems/2.6.0/gems/oxidized-0.26.3/lib/oxidized/core.rb:14:in `new'
/nix/store/a7l62nsy8472d0l68n21jsijhgi0g6an-ruby2.6.4-oxidized-0.26.3/lib/ruby/gems/2.6.0/gems/oxidized-0.26.3/lib/oxidized/core.rb:14:in `initialize'
/nix/store/a7l62nsy8472d0l68n21jsijhgi0g6an-ruby2.6.4-oxidized-0.26.3/lib/ruby/gems/2.6.0/gems/oxidized-0.26.3/lib/oxidized/core.rb:4:in `new'
/nix/store/a7l62nsy8472d0l68n21jsijhgi0g6an-ruby2.6.4-oxidized-0.26.3/lib/ruby/gems/2.6.0/gems/oxidized-0.26.3/lib/oxidized/core.rb:4:in `new'
/nix/store/a7l62nsy8472d0l68n21jsijhgi0g6an-ruby2.6.4-oxidized-0.26.3/lib/ruby/gems/2.6.0/gems/oxidized-0.26.3/lib/oxidized/cli.rb:13:in `run'
/nix/store/6b1wx6kifsb2683n7bi46p6giwldh44d-oxidized-0.26.3/lib/ruby/gems/2.6.0/gems/oxidized-0.26.3/bin/oxidized:8:in `<top (required)>'
/nix/store/3wgvw0z95whn0x7wv870qmmvdjmqr495-oxidized-0.26.3/bin/oxidized:18:in `load'
/nix/store/3wgvw0z95whn0x7wv870qmmvdjmqr495-oxidized-0.26.3/bin/oxidized:18:in `<main>'
--------------------------------------------------

```
**Expected behavior**
Oxidized should start normally.

**Additional context**

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.71, NixOS, 19.09pre-git (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70838
