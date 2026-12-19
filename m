From: "wariuccio" <wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papra: 26.7.1 -> 26.8.0
Date: Sat, 19 Dec 2026 23:21:22 +0000
Message-ID: <604601.r6426987828@nixpkgs.nixlore.dev>
In-Reply-To: <604601@nixpkgs.nixlore.dev>
References: <604601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604601#pullrequestreview-6426987828
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I tried the new version of the package on my system and hit this issue:
```
Starting papra.service...
node:internal/modules/esm/resolve:269
  return new ERR_PACKAGE_IMPORT_NOT_DEFINED(
         ^
TypeError [ERR_PACKAGE_IMPORT_NOT_DEFINED]: Package import specifier "#cjs-loader" is not defined imported from /nix/store/n7ybagfxifrh1z2kl6xv0l7lxr41jddq-tsx-4.23.16/li>
    at importNotDefined (node:internal/modules/esm/resolve:269:10)
    at packageImportsResolve (node:internal/modules/esm/resolve:719:9)
    at moduleResolve (node:internal/modules/esm/resolve:829:16)
    at defaultResolve (node:internal/modules/esm/resolve:973:11)
    at #cachedDefaultResolve (node:internal/modules/esm/loader:758:20)
    at #resolveAndMaybeBlockOnLoaderThread (node:internal/modules/esm/loader:778:38)
    at ModuleLoader.resolveSync (node:internal/modules/esm/loader:816:56)
    at ModuleLoader.getOrCreateModuleJob (node:internal/modules/esm/loader:655:27)
    at ModuleJobSync.syncLink (node:internal/modules/esm/module_job:328:33)
    at ModuleJobSync.link (node:internal/modules/esm/module_job:626:17) {
  code: 'ERR_PACKAGE_IMPORT_NOT_DEFINED'
}
Node.js v26.15.1
papra.service: Control process exited, code=exited, status=1/FAILURE
papra.service: Failed with result 'exit-code'.
Failed to start papra.service.
```

I'm going to check if this is the issue flagged by `passthru.tests` or if there is also something else
