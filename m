From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass-ui: init at 0.7.0
Date: Sun, 28 Jun 2020 21:07:13 +0000
Message-ID: <86169.rc446698310@nixpkgs.nixlore.dev>
In-Reply-To: <86169.rc446636904@nixpkgs.nixlore.dev>
References: <86169@nixpkgs.nixlore.dev> <86169.rc446636904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86169#discussion_r446698310
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gopass-ui/default.nix b/pkgs/applications/misc/gopass-ui/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +    tslint '{src,test,mocks}/**/*.{ts,tsx,js,jsx}' --project ./tsconfig.json
> +    jest --testRegex '\.test\.tsx?$'
> +
> +    # npm run test:integration
> +    # jest --testRegex '\.itest\.ts$'
> +  '';
> +
> +  installPhase = ''

For the electron-builder pas for mac:

```bash
$ rm -rf /home/rgauthier/.cache/electron/

$ USE_SYSTEM_MKSQUASHFS=1 electron-builder --mac --dir
  • electron-builder  version=22.5.1 os=4.19.84
  • loaded configuration  file=package.json ("build" field)
  • writing effective config  file=release/builder-effective-config.yaml
  • packaging       platform=darwin arch=x64 electron=7.2.3 appOutDir=release/mac
  • downloading     url=https://github.com/electron/electron/releases/download/v7.2.3/electron-v7.2.3-darwin-x64.zip size=64 MB parts=8
  • downloaded      url=https://github.com/electron/electron/releases/download/v7.2.3/electron-v7.2.3-darwin-x64.zip duration=15.731s
  • skipped macOS application code signing  reason=supported only on macOS

$ tree ./release/mac/Gopass\ UI.app/ | head -n 5
./release/mac/Gopass UI.app/
└── Contents
    ├── Frameworks
    │   ├── Electron Framework.framework
    │   │   ├── Electron Framework -> Versions/Current/Electron Framework
# ..
```

You can see the side effect `/home/rgauthier/.cache/electron/` of the download. electron-builder would need to be patched to avoid this. Also, this electron builder things brings some non nixpkgs electron binaries which have to be patched with patchelf. What we did instead is to use the nixpkgs `electron_7`, which prevent introducing binaries.
