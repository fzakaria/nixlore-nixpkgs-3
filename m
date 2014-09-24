From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ruby: Fix broken `system` method
Date: Wed, 24 Sep 2014 02:12:41 +0000
Message-ID: <4245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4245
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ruby's `system` and backtick methods don't process environment variables correctly.

Using Ruby installed on my system (Darwin):
```
irb(main):001:0> `X=X echo test`
=> "test\n"
irb(main):002:0> system 'X=X echo test'
test
=> true
```
Using Ruby installed via Nix:
```
irb(main):001:0> `X=X echo test`
Errno::ENOENT: No such file or directory - X=X echo test
        from (irb):1:in ``'
        from (irb):1
        from /nix/store/wf1l3jn8mr8jb9rhw28gnmgxsdzp8dx2-ruby-1.9.3-p547/bin/irb:12:in `<main>'
irb(main):002:0> system 'X=X echo test'
=> nil
```
I'm going to take a look into this and see if I can figure out what's going on. Perhaps the configure script is confused.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4245
