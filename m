From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Default fonts configuration not working
Date: Fri, 10 Jun 2016 17:51:26 +0000
Message-ID: <16026.c225250212@nixpkgs.nixlore.dev>
In-Reply-To: <16026@nixpkgs.nixlore.dev>
References: <16026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16026#issuecomment-225250212
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at each one of the config files reported by the command `FC_DEBUG=1024 fc-match monospace` I can find just two files that mention both the `monospace` and the `DejaVu Sans Mono` families:
``` shell
$ grep -i 'DejaVu Sans Mono' $(grep -lir monospace /nix/store/s7ik4lhwl0r8kx83x9gly2bb8h52z8r9-fontconfig-2.11.1/etc/fonts/conf.d/* /etc/fonts/2.11/conf.d/*)
/nix/store/s7ik4lhwl0r8kx83x9gly2bb8h52z8r9-fontconfig-2.11.1/etc/fonts/conf.d/45-latin.conf:       <family>DejaVu Sans Mono</family>
/nix/store/s7ik4lhwl0r8kx83x9gly2bb8h52z8r9-fontconfig-2.11.1/etc/fonts/conf.d/60-latin.conf:           <family>DejaVu Sans Mono</family>
```
- `45-latin.conf`, that sets a `default` alias:
``` font
    <alias>
        <family>DejaVu Sans Mono</family>
        <default><family>monospace</family></default>
    </alias>
```
- `60-latin.conf`, that sets a `prefer` alias:
``` font
    <alias>
        <family>monospace</family>
        <prefer>
            <family>Bitstream Vera Sans Mono</family>
            <family>DejaVu Sans Mono</family>
            <family>Inconsolata</family>
            <family>Andale Mono</family>
            <family>Courier New</family>
            <family>Cumberland AMT</family>
            <family>Luxi Mono</family>
            <family>Nimbus Mono L</family>
            <family>Courier</family>
        </prefer>
    </alias>
```
Maybe this information can help to find a fix.
