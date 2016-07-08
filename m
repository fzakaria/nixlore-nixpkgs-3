From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pidgin-osd: init at 0.1.0
Date: Fri, 08 Jul 2016 13:01:08 +0000
Message-ID: <16792.c231353237@nixpkgs.nixlore.dev>
In-Reply-To: <16792@nixpkgs.nixlore.dev>
References: <16792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16792#issuecomment-231353237
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you have to use pidgin-with-plugins, as described by [the directions for OTR](https://nixos.org/wiki/Pidgin_with_OTR) (at least, that's what I did).  I installed to my user using nix-env, with the following in my .nixpkgs/config.nix:

```
  packageOverrides = pkgs: with pkgs; rec {
    pidgin-with-plugins = pkgs.pidgin-with-plugins.override {
      plugins = [ pidginotr pidginosd ];
    };
  };
```
