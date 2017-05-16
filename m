From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh: Add Newline to KnownHostsText
Date: Tue, 16 May 2017 05:24:17 +0000
Message-ID: <25818.c301678775@nixpkgs.nixlore.dev>
In-Reply-To: <25818@nixpkgs.nixlore.dev>
References: <25818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25818#issuecomment-301678775
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Travis error was:

    The log length has exceeded the limit of 4 MB (this usually means that the test suite is raising the same exception over and over).

    The job has been terminated

For some reason, the script decided to build a lot of stuff. Excerpt from the log:

```
=== Verifying that nixpkgs evaluates...
travis_fold:end:nixpkgs-verify
travis_fold:start:nixpkgs-manual
=== Checking nixpkgs manuals
these derivations will be built:
  /nix/store/zgjqdld5wbl0lia1wrbr3x6narhzd80p-ghc-8.0.2.drv
  /nix/store/8g2cc26k4dladnm7q4nps4gfvdbwpw3f-hscolour-1.24.1.drv
  /nix/store/0iq7i07czbillbgbnv6m3ghb169ihylx-string-qq-0.0.2.drv
  /nix/store/3g4p8krh0nb9qh5i2qxmclh2zx20pn7z-random-1.1.drv
  /nix/store/5m69wgpxw9ffz0glwabnbcxbgnvzqp8n-extensible-exceptions-0.1.1.4.drv
  /nix/store/a9p9ic50zzax792m6fml6003lvaic9sa-ansi-terminal-0.6.2.3.drv
  /nix/store/cqj4pavnxhxplmpsy5722c11c6869xqj-text-1.2.2.1.drv
  /nix/store/gxx1awram5nra1p6r9mp6aa3wgk4jvcp-xml-1.3.14.drv
  /nix/store/ixyh99x9yk8v4wbpy13f8dj8brfb00fx-ansi-wl-pprint-0.6.7.3.drv
  /nix/store/fq7d9bgs0x4iw19p7fympclldjpi90fs-mtl-2.2.1.drv
  /nix/store/igwsnxhy4ki9ql901v0gx57yf7nv0csi-regex-base-0.93.2.drv
```

and so on.

I don't see how `ssh.nix` should affect any of that (I tried manually introducing a syntax error into `ssh.nix` and patch built fine) so I'm going to assume something is wrong with the Travis CI setup.
