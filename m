From: "castilma" <castilma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Pidgin with OTR
Date: Sat, 21 Oct 2017 22:43:06 +0000
Message-ID: <13248.c338437384@nixpkgs.nixlore.dev>
In-Reply-To: <13248@nixpkgs.nixlore.dev>
References: <13248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13248#issuecomment-338437384
X-GitHub-Login: castilma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this link is dead. or do you mean, that that page should be written?

here is how i did it:
put this into .config/nixpkgs/config.nix 
```
{
  packageOverrides = pkgs: rec {
   pidgin-with-plugins  = pkgs.pidgin-with-plugins.override {
        plugins = [ pkgs.pidginotr ];};
  };
}
```
and then 
$ nix-env -iA nixos.pidgin-with-plugins
