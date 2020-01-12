From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quartus: init at 19.1.0.670
Date: Sun, 12 Jan 2020 19:31:43 +0000
Message-ID: <75561.c573448918@nixpkgs.nixlore.dev>
In-Reply-To: <75561@nixpkgs.nixlore.dev>
References: <75561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75561#issuecomment-573448918
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, missed the previous comment. I get the following checksums for the `ModelSimSetup` file. The `md5sum` matches that published on the download website:

```
> md5sum ModelSimSetup-19.1.0.670-linux.run 
142526799b9f80e1fe1d11743724a668  ModelSimSetup-19.1.0.670-linux.run
> sha256sum ModelSimSetup-19.1.0.670-linux.run
d9f841c12a0d7360222068610dca23bff6ac90e9f48aaa2c429b321952763b48  ModelSimSetup-19.1.0.670-linux.run
```

`nix-prefetch-url` produces the checksum added in the PR. `nix-store --add` however comes up with a different store path, I'm not sure what's up with that.

```
> nix-prefetch-url file://(pwd)/ModelSimSetup-19.1.0.670-linux.run
warning: dumping very large path (> 256 MiB); this may run out of memory
[998.7 MiB DL]
path is '/nix/store/0bi68pph1sn7c1dgfg4d4dyvfglds1lv-ModelSimSetup-19.1.0.670-linux.run'
0j1vfr91jclv88nam2plx68arxmz4g50sqb840i60wqd5b0l3y6r
> nix-store --add ./ModelSimSetup-19.1.0.670-linux.run 
warning: dumping very large path (> 256 MiB); this may run out of memory
/nix/store/b6cc9qpmiq8h441984p555601s3w4p2v-ModelSimSetup-19.1.0.670-linux.run
```

I notice the hash part of the path from `nix-prefetch-url` matches the `.lock` file from @doronbehar above.

Additionally, `vsim` works if I apply the following overlay: `self: super: { libpng = super.libpng12; }`. Is there a way to apply this to the `multiPkgs` of `buildFHSUserEnv`?
