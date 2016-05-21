From: "mirrexagon" <mirrexagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keepass: no way to install plugins
Date: Sat, 21 May 2016 23:53:54 +0000
Message-ID: <15514.c220806636@nixpkgs.nixlore.dev>
In-Reply-To: <15514@nixpkgs.nixlore.dev>
References: <15514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15514#issuecomment-220806636
X-GitHub-Login: mirrexagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have to tell KeePass to use the plugin by overriding the `plugins` list that gets passed to the derivation. I have something like this:

``` nix
# ~/.nixpkgs/config.nix

{
  packageOverrides = pkgs: {
    keepass = pkgs.keepass.override {
      plugins = [ pkgs.keepass-keefox ];
    };
  };
}
```
