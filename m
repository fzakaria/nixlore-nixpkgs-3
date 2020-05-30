From: "hgiasac" <hgiasac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: init at 1.2.1
Date: Sat, 30 May 2020 05:14:33 +0000
Message-ID: <75527.c636278517@nixpkgs.nixlore.dev>
In-Reply-To: <75527@nixpkgs.nixlore.dev>
References: <75527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75527#issuecomment-636278517
X-GitHub-Login: hgiasac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker Several things need to be changed:

- New Hasura CLI (from 1.2.0) has extension plugin that is installed into `~/.hasura/plugins/bin/hasura-cli_ext` when run `hasura`. This breaking change is due to new feature of v2 migration and action plugins.

This extension binary requires `libstdc++.so.6` library.

```sh
ldd ~/.hasura/plugins/bin/hasura-cli_ext

linux-vdso.so.1 (0x00007ffd2cbeb000)
        libdl.so.2 => /nix/store/nwsn18fysga1n5s0bj4jp4wfwvlbx8b1-glibc-2.30/lib/libdl.so.2 (0x00007f42c6e18000)
        librt.so.1 => /nix/store/nwsn18fysga1n5s0bj4jp4wfwvlbx8b1-glibc-2.30/lib/librt.so.1 (0x00007f42c6e0e000)
        libstdc++.so.6 => not found
        libm.so.6 => /nix/store/nwsn18fysga1n5s0bj4jp4wfwvlbx8b1-glibc-2.30/lib/libm.so.6 (0x00007f42c6cce000)
        libgcc_s.so.1 => /nix/store/nwsn18fysga1n5s0bj4jp4wfwvlbx8b1-glibc-2.30/lib/libgcc_s.so.1 (0x00007f42c6cb4000)
        libpthread.so.0 => /nix/store/nwsn18fysga1n5s0bj4jp4wfwvlbx8b1-glibc-2.30/lib/libpthread.so.0 (0x00007f42c6c93000)
        libc.so.6 => /nix/store/nwsn18fysga1n5s0bj4jp4wfwvlbx8b1-glibc-2.30/lib/libc.so.6 (0x00007f42c6ad2000)
        /lib64/ld-linux-x86-64.so.2 => /nix/store/nwsn18fysga1n5s0bj4jp4wfwvlbx8b1-glibc-2.30/lib64/ld-linux-x86-64.so.2 (0x00007f42c6e1f000)
```
The CLI still works with SQL migrations, but metadata doesn't. New commands such as action generator don't work too

- From GraphQL Engine v1.2.2, Hasura team upgrade compiler to GHC 8.10. https://github.com/hasura/graphql-engine/pull/4518
