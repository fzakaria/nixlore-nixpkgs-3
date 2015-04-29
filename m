From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: builtins.toPath is misbehaving
Date: Wed, 29 Apr 2015 00:09:03 +0000
Message-ID: <7624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7624
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to have a function which can produce a path, in order to reduce a lot of boilerplate. But when I build a string dynamically at runtime, instead of hard-coding in a path, it fails to "notice" when the directory changes. It doesn't look at the directory to see if it's changed; it only looks at the AST and if the directory contents changes, it will not pick up that change.

Let's say I have a folder in `/home/anelson/project`. Now let's say I have a `default.nix` that looks like:
``` nix
# /home/anelson/project/default.nix
with import <nixpkgs> {};
buildPythonPackage {
  name = "test";
  src = ./.;
}
```
Now if I build it twice, it will correctly cache, and if I modify the folder, it will correctly rebuild:
```
/home/anelson> nix-build project # build first time
these derivations will be built:
  /nix/store/blahblah
unpacking sources
[...]
/nix/store/somehash

/home/anelson> nix-build project # Nothing changed, should cache
/nix/store/somehash

/home/anelson> touch project/newfile # modify the folder

/home/anelson> nix-build project # should rebuild
these derivations will be built:
  /nix/store/blahblah
unpacking sources
[...]
/nix/store/somenewhash
```
Yay! But, if I do the same thing with a string, this doesn't work:
``` nix
# /home/anelson/project/default.nix
with import <nixpkgs> {};
buildPythonPackage {
  name = "test";
  src = builtins.toPath "/home/anelson/project";
}
```
It will build once, but no more after that, unless I garbage collect.
```
/home/anelson> nix-build project # build first time
these derivations will be built:
  /nix/store/blahblah
unpacking sources
[...]
/nix/store/somehash

/home/anelson> nix-build project # Nothing changed, should cache
/nix/store/somehash

/home/anelson> touch project/newfile # modify the folder

/home/anelson> nix-build project # should rebuild
/nix/store/somehash
```
How can I get around this? It's really tedious to hard-code in all of the paths. I want to be able to generate the paths declaratively. For example, I have a function which roughly looks like this:
``` nix
{repo_dir}:
{
  buildPkg = {repo, pkg_name, ...}@attrs: 
    buildPythonPackage (attrs // {
      name = pkg_name;
      src = builtins.toPath "${repo_dir}/${repo}/${pkg_name}";
    });
}
```
But as it is, I can't rely on changes being pulled in when developing on my local machine. How can I get around this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7624
