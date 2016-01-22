From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildRubyGem: missing Gemfile features
Date: Fri, 22 Jan 2016 18:58:17 +0000
Message-ID: <12556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12556
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This started appearing after adding a `gem: "mygem", path: "vendor/mygem"` in my `Gemfile` and using the bundix output. I suppose the functionality is not there yet. I tried tracing the error to implement the missing bit but couldn't find where the exception was thrown:

```
$ nix-shell --trace
error: while evaluating the attribute ‘env’ of the derivation ‘xxx-shell’ at /Users/zimbatm/code/github.com/xxx/shell.nix:6:3:
while evaluating the attribute ‘pkgs’ of the derivation ‘xxx-gems’ at /nix/store/6mynqlrxvzpvr7744j96fnicpvzv57ir-nixpkgs-16.03pre75757.4ac1987/nixpkgs/pkgs/build-support/trivial-builders.nix:10:14:
while evaluating anonymous function at /nix/store/6mynqlrxvzpvr7744j96fnicpvzv57ir-nixpkgs-16.03pre75757.4ac1987/nixpkgs/pkgs/development/interpreters/ruby/bundler-env/default.nix:32:56, called from /nix/store/6mynqlrxvzpvr7744j96fnicpvzv57ir-nixpkgs-16.03pre75757.4ac1987/nixpkgs/lib/attrsets.nix:165:52:
while evaluating ‘makeOverridable’ at /nix/store/6mynqlrxvzpvr7744j96fnicpvzv57ir-nixpkgs-16.03pre75757.4ac1987/nixpkgs/lib/customisation.nix:54:24, called from /nix/store/6mynqlrxvzpvr7744j96fnicpvzv57ir-nixpkgs-16.03pre75757.4ac1987/nixpkgs/pkgs/development/interpreters/ruby/bundler-env/default.nix:33:5:
while evaluating anonymous function at /nix/store/6mynqlrxvzpvr7744j96fnicpvzv57ir-nixpkgs-16.03pre75757.4ac1987/nixpkgs/pkgs/development/interpreters/ruby/build-ruby-gem/default.nix:26:1, called from /nix/store/6mynqlrxvzpvr7744j96fnicpvzv57ir-nixpkgs-16.03pre75757.4ac1987/nixpkgs/lib/customisation.nix:56:12:
buildRubyGem: don't know how to build a gem of type "path"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12556
