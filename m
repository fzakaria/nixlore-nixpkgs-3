From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qtbase depends on mariadb-server
Date: Sun, 22 Sep 2019 18:45:49 +0000
Message-ID: <69257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69257
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This increases the closure size of anything depending on `qtbase` by about 200 MiB, relative to NixOS 19.03.

```
# nix why-depends /nix/store/47si3j8shlq7qm66bhdlwwc4r7s046xn-nixos-system-hagbard-19.09.20190922.16fc57b /nix/store/6mw46b8fi7jwhiwjk9jhm1ispcy7bcar-mariadb-server-10.3.18
/nix/store/47si3j8shlq7qm66bhdlwwc4r7s046xn-nixos-system-hagbard-19.09.20190922.16fc57b
╚═══activate: …art_kdeinit.echo -n "/nix/store/hqbzf9k4chwn4ch8naka5c4r6mpa5gqv-kinit-5.61.0/libexec/kf5/start_…
    => /nix/store/hqbzf9k4chwn4ch8naka5c4r6mpa5gqv-kinit-5.61.0
    ╚═══bin/.kdeinit5-wrapped: …gk1-libX11-1.6.8/lib:/nix/store/6a40srfrb6j4dn9dmf2rknarivd0anrk-qtbase-5.12.3/lib:/nix/store/ni…
        => /nix/store/6a40srfrb6j4dn9dmf2rknarivd0anrk-qtbase-5.12.3
        ╚═══lib/libQt5AccessibilitySupport.la: …ups-2.2.12-lib/lib -L/nix/store/6mw46b8fi7jwhiwjk9jhm1ispcy7bcar-mariadb-server-10.3.18/lib -L=/…
            => /nix/store/6mw46b8fi7jwhiwjk9jhm1ispcy7bcar-mariadb-server-10.3.18
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69257
