From: "dontlookherepls" <dontlookherepls@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: iosevka 34.9.2
Date: Mon, 28 Dec 2026 07:07:24 +0000
Message-ID: <607212.c8142401034@nixpkgs.nixlore.dev>
In-Reply-To: <607212@nixpkgs.nixlore.dev>
References: <607212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607212#issuecomment-8142401034
X-GitHub-Login: dontlookherepls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still getting build errors:

```nix

error: Cannot build '/nix/store/l80pjih5f2pxin7b556vdm0kzqz4kw23-Iosevka-34.9.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/rnz2ssq0pbqvswhlcnlc7qp330yhmhyv-Iosevka-34.9.2
       Last 25 log lines:
       > node_modules/verda/node_modules/which/bin/which.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q723lv45zg1xy7881wpqwi21savb1cmm-nodejs-27.0.0-alpha.0.5.0/bin/node"
       > node_modules/otb-ttc-bundle/bin/otb-ttc-bundle: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q723lv45zg1xy7881wpqwi21savb1cmm-nodejs-27.0.0-alpha.0.5.0/bin/node"
       > node_modules/@biomejs/biome/bin/biome: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q723lv45zg1xy7881wpqwi21savb1cmm-nodejs-27.0.0-alpha.0.5.0/bin/node"
       > node_modules/escodegen/bin/escodegen.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q723lv45zg1xy7881wpqwi21savb1cmm-nodejs-27.0.0-alpha.0.5.0/bin/node"
       > node_modules/escodegen/bin/esgenerate.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/q723lv45zg1xy7881wpqwi21savb1cmm-nodejs-27.0.0-alpha.0.5.0/bin/node"
       > npm warn Unknown env config "nodedir". This will error in a future major version of npm. See `npm help npmrc` for supported config options.
       > npm warn Unknown env config "platform". This will error in a future major version of npm. See `npm help npmrc` for supported config options.
       > npm warn Unknown env config "arch". This will error in a future major version of npm. See `npm help npmrc` for supported config options.
       > rebuilt dependencies successfully
       > patching script interpreter paths in node_modules
       > Finished npmConfigHook
       > patchPhase completed in 37 seconds
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > npm warn "ttf::Iosevka" is being parsed as a normal command line argument.
       > npm warn Unknown env config "nodedir". This will error in a future major version of npm. See `npm help npmrc` for supported config options.
       > npm warn Unknown env config "platform". This will error in a future major version of npm. See `npm help npmrc` for supported config options.
       > npm warn Unknown env config "arch". This will error in a future major version of npm. See `npm help npmrc` for supported config options.
       > npm error code EUNKNOWNCONFIG
       > npm error Unknown cli flag:
       > npm error   - --targets
       > npm error Run `npm help config` for supported options.
       > npm error Log files were not written due to an error writing to the directory: /nix/store/rpf77gzv84ywzs4dq7c8wqcpnqacqp2r-Iosevka-34.9.2-npm-deps/_logs
       > npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
       For full logs, run:
         nix log /nix/store/l80pjih5f2pxin7b556vdm0kzqz4kw23-Iosevka-34.9.2.drv
error: Cannot build '/nix/store/alkjkf703k63h614vr2f4lm1jjadcyd4-fc-00-nixos-cache.conf.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/049xx2rzaiqnx3vhhx6z7rljxaqi7jql-fc-00-nixos-cache.conf
error: Cannot build '/nix/store/f2ylzrrj58jpn7b1i66snj6a0z9x9zza-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ngja5mksza7xr9hr0i9df3vyc4l7qdmv-home-manager-path
error: Cannot build '/nix/store/51bg5bpjy7ylhnp6g9mzsiax09v971sw-fontconfig-conf.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/691x7s1hm02h1yqnzkhqnab1radllwq4-fontconfig-conf
error: Cannot build '/nix/store/nzw86apr59lcyh16kb760h47jvff0lsn-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4w0pym4qrpr98ldp3yj8c4bbvlk5jd1w-home-manager-generation
error: Cannot build '/nix/store/xl5wjbl4zzmyqcb16kg6hfyiw9ny90j6-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5zv8hgmqzb41dzds10qdwn7l10vgd4w4-user-environment
error: Cannot build '/nix/store/32q0phj540qa5xwkbfxcgpf9fkm41znk-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0fr8w22vi67vzdvwlqdr3xi5m65n2cm3-etc
error: Cannot build '/nix/store/nfwi3l19ybamdp8z70fr6r3gmfbpdnfk-nixos-system-intel-laptop-27.05.20261226.08188e7.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/wgiishmmlmlzkqyvda8d0w1y939ybc17-nixos-system-intel-laptop-27.05.20261226.08188e7
```nix
