From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spaceFM's su, sudo and sudo
Date: Sat, 28 May 2016 09:44:50 +0000
Message-ID: <15758.c222299935@nixpkgs.nixlore.dev>
In-Reply-To: <15758@nixpkgs.nixlore.dev>
References: <15758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15758#issuecomment-222299935
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option still exists and you can still change the compile time flag by correcting it to _--with-preferable-sudo=${pkgs.gksu}/bin/gksu_, but you'll need gksu as a runtime dependency AND it still won't work on it's own:
SpaceFM will complain with the error "Please configure a valid Terminal SU command in View[Preferences] Advanced" despite not needing it when trying to _Edit As Root_.

That is, **unless both terminal_su and graphical_su are correctly configured in _spacefm.conf_, _Edit As Root_ will fail.**

Regarding _--sysconfdir_, as long as the end result is a correctly configured _spacefm.conf_ that SpaceFM can find, it should work. I'm not in-front of my box right now, but I'll try the following in _configuration.nix_ later to test it out:

```
nixpkgs.config = {
    allowUnfree = true;
    packageOverrides = pkgs: {
      spaceFM = pkgs.stdenv.lib.overrideDerivation pkgs.spaceFM (oldAttrs : {
        configureFlags = [
          "--with-bash-path=${pkgs.bash}/bin/bash"
          "--with-preferable-sudo=${pkgs.gksu}/bin/gksu"
          "--sysconfdir =$out/etc"
        ];
        postInstall = ''
          echo 'terminal_su=${pkgs.sudo}/bin/sudo > $out/etc/spacefm/spacefm.conf'
          echo 'graphical_su=${pkgs.sudo}/bin/gksu >> $out/etc/spacefm/spacefm.conf'
        '';
      });
    };
  };
```

Though like I said, I'd personally opt to avoid declaring _--with-preferable-sudo_ at all since it's superfluous to _spacefm.conf_ and may cause troubles down the line regarding dependencies if the user doesn't have gksu in run-time or uses an alternative...
