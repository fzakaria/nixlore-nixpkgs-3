From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docs: add examples of overriding attrsets and functions
Date: Tue, 03 Feb 2015 16:38:56 +0000
Message-ID: <5725.c72684482@nixpkgs.nixlore.dev>
In-Reply-To: <5725@nixpkgs.nixlore.dev>
References: <5725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5725#issuecomment-72684482
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

This is somehow related so I ask here, if it's not ok, please do tell me, thanks.

So, I'm behind a proxy and I cannot install the git-remote-hg derivation (which uses git/ssh protocol).
I can modify the derivation source and install it this way but I'd like a proper override.

So I'm trying to override it to use the `https` protocol over the `ssh` one.

Here is my tryout based on what I understood and this sample:

``` nix
  nixpkgs.config = {
    packageOverrides = pkgs: {
      gitAndTools = pkgs.gitAndTools // {
        git-remote-hg = pkgs.lib.overrideDerivation pkgs.gitAndTools.git-remote-hg (attrs: attrs // {
          src = pkgs.fetchgit {
            url = "https://github.com/fingolfin/git-remote-hg.git";
            sha256 = "7c61c8f2be47d96c4244f0f8a3c8f9b994994b15dbe1754581f746888d705463";
          };
        });
      };
    };
  };
```

Unfortunately, trying to install this, I have the following error.

``` sh
# tony at lenovo in ~ [16:54:21]
$ sudo nixos-rebuild switch
[sudo] password for tony:
building Nix...
building the system configuration...
error: cannot coerce a set to a string, at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/applications/version-management/git-and-tools/git-remote-hg/default.nix":8:3
(use ‘--show-trace’ to show detailed location information)
```

Looking at the mentioned file, it makes reference to the `name` attribute.

/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/applications/version-management/git-and-tools/git-remote-hg/default.nix:

``` nix
1  { stdenv, fetchgit, mercurial, makeWrapper,
2   asciidoc, xmlto, dbus, docbook_xsl, docbook_xml_dtd_45, libxslt, libxml2
3  }:
4
5  stdenv.mkDerivation rec {
6    rev = "185852eac44c25ae2e8d3b3fb6c9630e754e6363";
7    version = "v0.2-185852eac44c25ae2e8d3b3fb6c9630e754e6363";
8    name = "git-remote-hg-${version}";
```

This attribute is a string and not a set as mentioned.
I do not touch it since I want to keep it as is from the `(attr: attr // {` part.

Could someone explain what I'm doing wrong please?

Thanks in advance.

Cheers,
