From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: warning about inetutils vs net-tools ifconfig behaving differently
Date: Fri, 06 Jul 2018 08:06:06 +0000
Message-ID: <43105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43105
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've spent some time debugging a strange issue while packaging mininet so I thought I would leave a trace. To give mininet access to the telnet binary I wrapped it like this 
```
      makeWrapper ${pyEnv}/bin/mn $out/bin/mn \
       --prefix PATH : "${pkgs.telnet}/bin:${pkgs.which}/bin"
```

but this had the side effect of adding an alternative `ifconfig` binary in PATH. In fact, pkgs.telnet is an alias for pkgs.inetutils. Thing is inetutils' ifconfig doesn't behave the same as net-tools' ifconfig. The first one displays the interface configuration on `ifconfig lo up` while the second displays nothing. Mininet expects the latter (else it throws an error). I wonder if telnet should be in another output of inetutils to prevent this ? I think I will use the busybox binary for now (there also seems to be one in libtelnet)


## Technical details

nixos-unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43105
