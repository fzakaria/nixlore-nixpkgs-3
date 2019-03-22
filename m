From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jekyll: "jekyll new" does not work
Date: Fri, 22 Mar 2019 14:49:27 +0000
Message-ID: <58126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58126
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Jekyll, the static website generator, is broken on current master, current unstable-small and on 18.09. There are two unrelated issues. If you give me a little guidance, then I might be able to compile a pull request. :-)

### Steps to reproduce

Here is the first problem:

    $ nix-shell -p jekyll
    [nix-shell:/tmp]$ jekyll new foo
    Running bundle install in /tmp/foo...
    jekyll 3.8.4 | Error:  No such file or directory - ruby

The problem is that `jekyll` calls `ruby`, but `ruby` is not in the PATH. A workaround is to pull `ruby` into the scope of the shell. But then a different issue arises:

    $ nix-shell -p jekyll -p ruby
    [nix-shell:/tmp]$ jekyll new foo
    Running bundle install in /tmp/foo...
      Bundler: There was an error accessing `/nix/store/6ciijc5zqlj63fk6vf9h677l8z9rwchb-gemfile-and-lockfile/.bundle/config`.
      Bundler: The underlying system error is Errno::EROFS: Read-only file system @ dir_s_mkdir -
      Bundler: /nix/store/6ciijc5zqlj63fk6vf9h677l8z9rwchb-gemfile-and-lockfile/.bundle

This seems to be resurfacement of the bug fixed in [closed issue 18784](https://github.com/NixOS/nixpkgs/issues/18784).

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.0, NixOS, 19.09pre172038.5d3fd3674a6 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.09pre172038.5d3fd3674a6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58126
