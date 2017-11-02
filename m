From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: build from source
Date: Thu, 02 Nov 2017 16:35:19 +0000
Message-ID: <31137.c341481087@nixpkgs.nixlore.dev>
In-Reply-To: <31137@nixpkgs.nixlore.dev>
References: <31137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31137#issuecomment-341481087
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checksum seems be wrong:

```
...
npm WARN optional SKIPPING OPTIONAL DEPENDENCY: 7zip-bin-win@2.1.0 (node_modules/7zip-bin-win):
npm WARN notsup SKIPPING OPTIONAL DEPENDENCY: Unsupported platform for 7zip-bin-win@2.1.0: wanted {"os":"win32","arch":"any"} (current: {"os":"linux","arch":"x64"})
npm WARN optional SKIPPING OPTIONAL DEPENDENCY: 7zip-bin-win@2.1.0 (node_modules/electron-builder-squirrel-windows/node_modules/7zip-bin-win):
npm WARN notsup SKIPPING OPTIONAL DEPENDENCY: Unsupported platform for 7zip-bin-win@2.1.0: wanted {"os":"win32","arch":"any"} (current: {"os":"linux","arch":"x64"})
added 908 packages in 52.274s
output path '/nix/store/aknfmf7rqs2kv5wgbslh3q595rjd6q4m-node_modules' has r:sha256 hash '0gllw4zbrx7fagcrqfzsvw3rlzfqvmf4x04436xwfphl1h3pyw5q' when '09z6r17v1nikcfzbs06mvv5pl4zdclf6xcryfiy9iv8nd0rv8nzw' was expected
cannot build derivation '/nix/store/7ngmcvgmfcn5h343h72bqak62h1kqhr8-rambox-bare-0.5.13.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8p3jb1bwgkp1il3wlvry6q0lva07q3dd-rambox-0.5.13.drv': 1 dependencies couldn't be built
error: build of '/nix/store/8p3jb1bwgkp1il3wlvry6q0lva07q3dd-rambox-0.5.13.drv' failed
The invocation of "nix-shell --keep-going -j4 --option build-use-sandbox true -p rambox" failed
```
