From: "lihop" <lihop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support Linux audit subsystem
Date: Sat, 29 Aug 2020 05:39:12 +0000
Message-ID: <11864.c683240813@nixpkgs.nixlore.dev>
In-Reply-To: <11864@nixpkgs.nixlore.dev>
References: <11864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11864#issuecomment-683240813
X-GitHub-Login: lihop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@saschagrunert I used [this patch](https://gist.github.com/lihop/1b15cbd2d5f2be44a747104bad406bc6) and in order to avoid the mass rebuild I applied it only to the package in the config file like so:
```
    environment.etc."audit-config/auditd.conf".text = let
      audit = pkgs.audit.overrideAttrs (oldAttrs: {
        patches = [ ./auditd-config.patch ] ++ oldAttrs.patches;
      });
    in ''
      write_logs = no
      dispatcher = ${audit}/bin/audispd
      space_left = 1
    '';
```
