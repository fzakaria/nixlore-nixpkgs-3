From: "KaiSforza" <KaiSforza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ruby-1.9.3 and bundler install issues
Date: Thu, 26 Feb 2015 20:11:07 +0000
Message-ID: <6577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6577
X-GitHub-Login: KaiSforza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I was working on installing ruby for a development environment, and it requires ruby 1.9.x, which is fine because nixos has a 1.9.3 version available to install. However, this comes with an issue.

The `ruby-1.9.3-p547` package works fine, contains `bin/ruby` as expected. But as soon as I ran `nix-env -u` to upgrade, things got weird.

There's another package, `ruby-1.9.3-p547-bundler-1.7.9`. Now in nix package specifications, this is the same package as `ruby-1.9.3-p547`, just with a different version number. The `bundler` part of this package _needs_ to be specified before the version number 1.9.3, or `ruby-$VERSION` needs to become `ruby$VERSION`.

Correct me if I'm wrong, but those are the two real solutions for this issue here...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6577
