From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove redundant services.dovecot2.package option
Date: Fri, 29 Apr 2016 19:01:54 +0000
Message-ID: <14898.c215849498@nixpkgs.nixlore.dev>
In-Reply-To: <14898@nixpkgs.nixlore.dev>
References: <14898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14898#issuecomment-215849498
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at this further and agree with @peti, to the extent that the option is not strictly necessary at the moment. Any desired customizations of dovecot can be made in isolation like so:
```
  nixpkgs.config.packageOverrides = let
    dovecotNixpkgs = import <nixpkgs> { config.packageOverrides = super: { ... } };
  in
    super: { dovecot = dovecotNixpkgs.dovecot; };
```
Nothing uses dovecot besides its plugins, so there is no interference problem with overriding dovecot (although there could be if new NixOS services were added that depend on dovecot). Multiple specifications of packageOverrides chain, so there is no problem with NixOS containers. And @dezgeg's comment is just misguided; since packageOverrides is specified in a NixOS module it has access to all the usual attributes (e.g. config.system.stateVersion).
