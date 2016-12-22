From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vagrant with Nokogiri fails with unresolved libxml2 and libxslt
Date: Thu, 22 Dec 2016 22:52:57 +0000
Message-ID: <21365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21365
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This will probably be the worst bug report I’ve ever written, but I know nothing about Vagrant and cannot share the `Vagrantfile` in question. But:

When using Vagrant with Nokogiri, I’m getting errors about `libexslt.so.0` and `libxml2.so.2` not being found:
```
/nix/store/9xirzqgx00iwmh2asaa8r7zb26x4sh76-vagrant-1.8.7/opt/vagrant/embedded/gems/gems/nokogiri-1.6.7.1/lib/nokogiri.rb:29:in `require': libexslt.so.0: cannot open shared object file: No such file or directory
- /nix/store/9xirzqgx00iwmh2asaa8r7zb26x4sh76-vagrant-1.8.7/opt/vagrant/embedded/gems/gems/nokogiri-1.6.7.1/lib/nokogiri/nokogiri.so (LoadError)
        from /nix/store/9xirzqgx00iwmh2asaa8r7zb26x4sh76-vagrant-1.8.7/opt/vagrant/embedded/gems/gems/nokogiri-1.6.7.1/lib/nokogiri.rb:29:in `rescue in <top (required)>'
        from /nix/store/9xirzqgx00iwmh2asaa8r7zb26x4sh76-vagrant-1.8.7/opt/vagrant/embedded/gems/gems/nokogiri-1.6.7.1/lib/nokogiri.rb:25:in `<top (required)>'
        from /home/mw/.vagrant.d/gems/gems/fog-xml-0.1.2/lib/fog/xml.rb:2:in `require'
        from /home/mw/.vagrant.d/gems/gems/fog-xml-0.1.2/lib/fog/xml.rb:2:in `<top (required)>'
        from /home/mw/.vagrant.d/gems/gems/fog-google-0.4.2/lib/fog/google.rb:3:in `require'
        from /home/mw/.vagrant.d/gems/gems/fog-google-0.4.2/lib/fog/google.rb:3:in `<top (required)>'
        from /home/mw/.vagrant.d/gems/gems/vagrant-google-0.2.5/lib/vagrant-google/action/connect_google.rb:14:in `require'
        from /home/mw/.vagrant.d/gems/gems/vagrant-google-0.2.5/lib/vagrant-google/action/connect_google.rb:14:in `<top (required)>'
        from /home/mw/.vagrant.d/gems/gems/vagrant-google-0.2.5/lib/vagrant-google/action.rb:91:in `block in action_read_state'
        from /home/mw/.vagrant.d/gems/gems/vagrant-google-0.2.5/lib/vagrant-google/action.rb:89:in `tap'
        from /home/mw/.vagrant.d/gems/gems/vagrant-google-0.2.5/lib/vagrant-google/action.rb:89:in `action_read_state'
        from /home/mw/.vagrant.d/gems/gems/vagrant-google-0.2.5/lib/vagrant-google/provider.rb:29:in `action'
        from /nix/store/9xirzqgx00iwmh2asaa8r7zb26x4sh76-vagrant-1.8.7/opt/vagrant/embedded/gems/gems/vagrant-1.8.7/lib/vagrant/machine.rb:188:in `block in action'
        from /nix/store/9xirzqgx00iwmh2asaa8r7zb26x4sh76-vagrant-1.8.7/opt/vagrant/embedded/gems/gems/vagrant-1.8.7/lib/vagrant/environment.rb:567:in `lock'
        from /nix/store/9xirzqgx00iwmh2asaa8r7zb26x4sh76-vagrant-1.8.7/opt/vagrant/embedded/gems/gems/vagrant-1.8.7/lib/vagrant/machine.rb:186:in `call'
        from /nix/store/9xirzqgx00iwmh2asaa8r7zb26x4sh76-vagrant-1.8.7/opt/vagrant/embedded/gems/gems/vagrant-1.8.7/lib/vagrant/machine.rb:186:in `action'
        from /home/mw/.vagrant.d/gems/gems/vagrant-google-0.2.5/lib/vagrant-google/provider.rb:45:in `state'
        from /nix/store/9xirzqgx00iwmh2asaa8r7zb26x4sh76-vagrant-1.8.7/opt/vagrant/embedded/gems/gems/vagrant-1.8.7/lib/vagrant/machine.rb:506:in `state'
        from /nix/store/9xirzqgx00iwmh2asaa8r7zb26x4sh76-vagrant-1.8.7/opt/vagrant/embedded/gems/gems/vagrant-1.8.7/lib/vagrant/machine.rb:145:in `initialize'
        from /nix/store/9xirzqgx00iwmh2asaa8r7zb26x4sh76-vagrant-1.8.7/opt/vagrant/embedded/gems/gems/vagrant-1.8.7/lib/vagrant/vagrantfile.rb:79:in `new'
        from /nix/store/9xirzqgx00iwmh2asaa8r7zb26x4sh76-vagrant-1.8.7/opt/vagrant/embedded/gems/gems/vagrant-1.8.7/lib/vagrant/vagrantfile.rb:79:in `machine'
        from /nix/store/9xirzqgx00iwmh2asaa8r7zb26x4sh76-vagrant-1.8.7/opt/vagrant/embedded/gems/gems/vagrant-1.8.7/lib/vagrant/environment.rb:669:in `machine'
        from /nix/store/9xirzqgx00iwmh2asaa8r7zb26x4sh76-vagrant-1.8.7/opt/vagrant/embedded/gems/gems/vagrant-1.8.7/lib/vagrant/plugin/v2/command.rb:177:in `block in with_target_vms'
        from /nix/store/9xirzqgx00iwmh2asaa8r7zb26x4sh76-vagrant-1.8.7/opt/vagrant/embedded/gems/gems/vagrant-1.8.7/lib/vagrant/plugin/v2/command.rb:210:in `call'
        from /nix/store/9xirzqgx00iwmh2asaa8r7zb26x4sh76-vagrant-1.8.7/opt/vagrant/embedded/gems/gems/vagrant-1.8.7/lib/vagrant/plugin/v2/command.rb:210:in `block in with_target_vms'
        from /nix/store/9xirzqgx00iwmh2asaa8r7zb26x4sh76-vagrant-1.8.7/opt/vagrant/embedded/gems/gems/vagrant-1.8.7/lib/vagrant/plugin/v2/command.rb:209:in `map'
        from /nix/store/9xirzqgx00iwmh2asaa8r7zb26x4sh76-vagrant-1.8.7/opt/vagrant/embedded/gems/gems/vagrant-1.8.7/lib/vagrant/plugin/v2/command.rb:209:in `with_target_vms'
        from /nix/store/9xirzqgx00iwmh2asaa8r7zb26x4sh76-vagrant-1.8.7/opt/vagrant/embedded/gems/gems/vagrant-1.8.7/plugins/commands/ssh/command.rb:41:in `execute'
        from /nix/store/9xirzqgx00iwmh2asaa8r7zb26x4sh76-vagrant-1.8.7/opt/vagrant/embedded/gems/gems/vagrant-1.8.7/lib/vagrant/cli.rb:42:in `execute'
        from /nix/store/9xirzqgx00iwmh2asaa8r7zb26x4sh76-vagrant-1.8.7/opt/vagrant/embedded/gems/gems/vagrant-1.8.7/lib/vagrant/environment.rb:308:in `cli'
        from /nix/store/9xirzqgx00iwmh2asaa8r7zb26x4sh76-vagrant-1.8.7/opt/vagrant/embedded/gems/gems/vagrant-1.8.7/bin/vagrant:189:in `<main>'
```
After adding these libs manually to `LD_LIBRARY_PATH`:
```
$ export LD_LIBRARY_PATH=/nix/store/1fg5f01kanf0xy9szqka0ichnfg4ha7k-libxslt-1.1.29/lib:$LD_LIBRARY_PATH
$ export LD_LIBRARY_PATH=/nix/store/mh7n2d60dy0bj5qhhgwhn55skbsqcnsz-libxml2-2.9.4/lib:$LD_LIBRARY_PATH
```
… and **then** running `vagrant up` or similar, everything works fine. However, with this single unsettling warning:
```
WARNING: Nokogiri was built against LibXML version 2.9.2, but has dynamically loaded 2.9.4
```
### Steps to reproduce

Cannot share the Vagrantfile, but—I think—reproduction for a developer that already knows Vagrant will be trivial.

## Technical details

* System: 16.09.1229.f52eaf4 (Flounder)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: "16.09.1229.f52eaf4"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21365
