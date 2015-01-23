From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ruby has a runtime dependency on another ruby
Date: Fri, 23 Jan 2015 09:43:21 +0000
Message-ID: <5914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5914
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example:

```
$ nix-store -qR $(nix-build -A ruby) | grep ruby
/nix/store/z2b4cvsy9j97bd0dqqy96gsnml4zr6q9-ruby-1.9.3-p547
/nix/store/n5rp0d6njynn7n7mnvi40fvip4203chv-ruby-1.9.3-p547
```

This makes Ruby's closure about 80 MB larger than it needs to be.

The reason is the file `lib/ruby/1.9.1/x86_64-linux/rbconfig.rb`, which contains two references to the "base ruby".

@cstrahan

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5914
