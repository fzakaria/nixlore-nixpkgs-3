From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.gitolite needs a way to configure .gitolite.rc
Date: Mon, 11 Sep 2017 19:39:20 +0000
Message-ID: <29249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29249
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`.gitolite.rc` is an important configuration file, some use cases require modifications to it. I need it to enable usage of `git-annex`; I'll propose a separate option for this, which would rely on resolution of this issue.

## Proposal

Direct replacement of this file is impractical because its default contents has many important stuff in it. So I propose the option `extraGitoliteRc` to append arbitrary text to this file. The file is a Perl script that defines configuration options by setting the `%RC` variable. By adding Perl code that manipulates this variable, we can do any necessary configuration changes.

The configuration would look like this:

```
services.gitolite.extraGitoliteRc = ''
  push( @{$RC{ENABLE}}, 'Kindergarten' );
'';
```

The script for `gitolite-init` service will gain the code that executes `gitolite print-default-rc` to get the default `.gitolite.rc` contents, and then, if `extraGitoliteRc` is defined, it will append the following lines to it:

```
# Added by Nixos:
push( @{$RC{ENABLE}}, 'Kindergarten' );
# per perl rules, this should be the last line in such a file:
1;
```

I already have a working implementation of this, I'll submit a PR in a day or so.

## Technical details

* System: 17.03.1817.694529e45d (Gorilla)
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: "17.03.1817.694529e45d"
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29249
