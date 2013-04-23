From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] experimental/multiple-versions-in-one-file
Date: Tue, 23 Apr 2013 13:45:14 +0000
Message-ID: <310.c16858659@nixpkgs.nixlore.dev>
In-Reply-To: <310@nixpkgs.nixlore.dev>
References: <310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310#issuecomment-16858659
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Excerpts from Peter Simons's message of Tue Apr 23 15:11:20 +0200 2013:

> If all code can be shared except for the `src` attribute, then why
> don't you just pass `src` to the function as an argument? 

Because this looks ugly (in all-packages.nix)

```
  foo_1_0 = callPackages { .. };
  foo_2_0 = foo_1_0.override {
    srcc = ..
  };
```
- and sometimes you also have to "merge" some additional buildInputs or
  add more build configurations such as
  
    { version ? "1.0" # could be "git"
    , more args }:
  
    mkDerivation (byVersion "name" version {
      "git" = {
        name = "name-git";
        src = 'git or svn sources';
        buildInputs = [ automake autoconf libtool ];
        preConfigure = "autogen.sh";
        configureFlags = [ '--disable-foo' ]; // because I'm too lazy to care about it at the moment
      };
      "1.0" = {
      // nothing special about 1.0, default setup
        name = ...
        src = fetchurl { ... };
      } {
  
  ```
  meta = {
    ...
  }
  ```
  
    }

That's a common case. And such simple cases are the ones I'd like to use
it for. If things get too complicated it should be refactored.

Because its easy to understand the differences by looking
at one file. If you have multiple files you have to use diff and whatnot.

Marc Weber
