From: "sjagoe" <sjagoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Rewrite RPATH of Vagrant-bundled nokogiri.so to reference $out/opt/vagrant/embedded/lib
Date: Sat, 07 Mar 2015 21:40:39 +0000
Message-ID: <6701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6701
X-GitHub-Login: sjagoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After installing vagrant and the vagrant-vsphere plugin (using the non-nix `vagrant plugin install vagrant-vsphere`), vagrant fails to load binaries that are bundled in the nix store. In this case, vagrant-vsphere adds some pure-ruby code that causes loading of nokogiri, which then fails to locate some required dependencies. The full traceback and ldd details are available at https://gist.github.com/sjagoe/f64880239c085c5c621c, with some extracts below.

This pull request patches the RPATH of nokogiri.so to add the location where the vagrant-bundled binaries are located.
```
/nix/store/svbyi8vv3fhzfkqmhmyv4z8yqb1qfjn6-vagrant-1.6.5/opt/vagrant/embedded/gems/gems/nokogiri-1.6.3.1/lib/nokogiri.rb:29:in `require': libiconv.so.2: cannot open shared object file: No such file or directory - /nix/store/svbyi8vv3fhzfkqmhmyv4z8yqb1qfjn6-vagrant-1.6.5/opt/vagrant/embedded/gems/gems/nokogiri-1.6.3.1/lib/nokogiri/nokogiri.so (LoadError)
        from /nix/store/svbyi8vv3fhzfkqmhmyv4z8yqb1qfjn6-vagrant-1.6.5/opt/vagrant/embedded/gems/gems/nokogiri-1.6.3.1/lib/nokogiri.rb:29:in `rescue in <top (required)>'
        from /nix/store/svbyi8vv3fhzfkqmhmyv4z8yqb1qfjn6-vagrant-1.6.5/opt/vagrant/embedded/gems/gems/nokogiri-1.6.3.1/lib/nokogiri.rb:25:in `<top (required)>'
        from /home/sjagoe/.vagrant.d/gems/gems/rbvmomi-1.6.0/lib/rbvmomi/trivial_soap.rb:4:in `require'
... skipped ...
        from /home/sjagoe/.vagrant.d/gems/gems/vagrant-vsphere-1.0.1/lib/vSphere/provider.rb:12:in `action'
        from /nix/store/svbyi8vv3fhzfkqmhmyv4z8yqb1qfjn6-vagrant-1.6.5/opt/vagrant/embedded/gems/gems/vagrant-1.6.5/lib/vagrant/machine.rb:163:in `block in action'
... skipped ...
        from /nix/store/svbyi8vv3fhzfkqmhmyv4z8yqb1qfjn6-vagrant-1.6.5/opt/vagrant/bin/../embedded/gems/gems/vagrant-1.6.5/bin/vagrant:174:in `<main>'
... truncated
```
```
$ ldd /nix/store/svbyi8vv3fhzfkqmhmyv4z8yqb1qfjn6-vagrant-1.6.5/opt/vagrant/embedded/gems/gems/nokogiri-1.6.3.1/lib/nokogiri/nokogiri.so
        libruby.so.2.0 => not found
        libiconv.so.2 => not found
        libz.so.1 => not found
$ readelf -d /nix/store/svbyi8vv3fhzfkqmhmyv4z8yqb1qfjn6-vagrant-1.6.5/opt/vagrant/embedded/gems/gems/nokogiri-1.6.3.1/lib/nokogiri/nokogiri.so

Dynamic section at offset 0x226518 contains 30 entries:
  Tag        Type                         Name/Value
 0x0000000000000001 (NEEDED)             Shared library: [libruby.so.2.0]
 0x0000000000000001 (NEEDED)             Shared library: [libiconv.so.2]
 0x0000000000000001 (NEEDED)             Shared library: [libz.so.1]
 0x000000000000001d (RUNPATH)            Library runpath: [${ORIGIN}/../lib]
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6701
base-commit: 0fd3db4ba1d1d6d3a6108970ef96b24853593414
