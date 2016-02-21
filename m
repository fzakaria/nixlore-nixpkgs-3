From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `gist` package dies looking for `bundler/setup`
Date: Sun, 21 Feb 2016 06:57:41 +0000
Message-ID: <13158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13158
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell -p gist --run gist` get me this error:
```
/nix/store/h4sibipp5fp83nk100mrp8qhypvd8lr9-ruby-2.3.0-p0/lib/ruby/2.3.0/rubygems/core_ext/kernel_require.rb:55:in `require': cannot load such file -- bundler/setup (LoadError)
        from /nix/store/h4sibipp5fp83nk100mrp8qhypvd8lr9-ruby-2.3.0-p0/lib/ruby/2.3.0/rubygems/core_ext/kernel_require.rb:55:in `require'
        from /run/current-system/sw/bin/gist:16:in `<main>'
```
`nix-shell -p gist bundler --run gist`, on the other hand, works flawlessly. But I'm not sure if adding the bundler package as a dependency would be the right way to fix this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13158
