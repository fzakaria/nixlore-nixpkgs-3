From: "ethorsoe" <ethorsoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: po4a build stuck in busyloop with services.sssd.enable
Date: Mon, 28 Oct 2019 07:32:17 +0000
Message-ID: <71296.c546825202@nixpkgs.nixlore.dev>
In-Reply-To: <71296@nixpkgs.nixlore.dev>
References: <71296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71296#issuecomment-546825202
X-GitHub-Login: ethorsoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since you asked (between the lines) whether there was more hacky but shorter way to do this. As Po4a is only used as buildInputs, you can feed it whatever you want without touching sssd files.
```
  nixpkgs.config = {
    packageOverrides = super:
    let pkgs_ = super.pkgs;
    in rec {
      sssd = pkgs.callPackage <nixpkgs/pkgs/os-specific/linux/sssd> {
        inherit (pkgs_.python27Packages) ldap;
	Po4a = super.pkgs.mbuffer;
      };
    };
  };
```
