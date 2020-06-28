From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass-ui: init at 0.7.0
Date: Sun, 28 Jun 2020 20:40:11 +0000
Message-ID: <86169.rc446695672@nixpkgs.nixlore.dev>
In-Reply-To: <86169.rc446636904@nixpkgs.nixlore.dev>
References: <86169@nixpkgs.nixlore.dev> <86169.rc446636904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86169#discussion_r446695672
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

That might be a bit more involved to fix as we're currently skipping the `electron-builder` pass which is unpure in that it attempts to download some binaries to create installable bundles. Do you know of a clean / simple way to generate the this app bundle dir content from what we have (exe and icons)?

Unpacking the official binaries bundle <https://github.com/codecentric/gopass-ui/releases/download/v0.7.0/Gopass.UI-0.7.0.dmg>, I can see there are a great deal of files there:
```bash
$ 7z x Gopass.UI-0.7.0.dmg
# ..
$ tree Gopass\ UI\ 0.7.0/Gopass\ UI.app/
Gopass UI 0.7.0/Gopass UI.app/
└── Contents
    ├── _CodeSignature
    │   └── CodeResources
    ├── Frameworks
    │   ├── Electron Framework.framework
    │   │   ├── Electron Framework
    │   │   ├── Libraries
    │   │   ├── Resources
    │   │   └── Versions
    │   │       ├── A
    │   │       │   ├── _CodeSignature
    │   │       │   │   └── CodeResources
    │   │       │   ├── Electron Framework
    │   │       │   ├── Libraries
    │   │       │   │   ├── libEGL.dylib
    │   │       │   │   ├── libffmpeg.dylib
    │   │       │   │   ├── libGLESv2.dylib
    │   │       │   │   ├── libswiftshader_libEGL.dylib
    │   │       │   │   └── libswiftshader_libGLESv2.dylib
    │   │       │   └── Resources
    │   │       │       ├── am.lproj
    │   │       │       │   └── locale.pak
# ..
    │   │       │       └── zh_TW.lproj
    │   │       │           └── locale.pak
    │   │       └── Current
    │   ├── Gopass UI Helper.app
    │   │   └── Contents
    │   │       ├── _CodeSignature
    │   │       │   └── CodeResources
    │   │       ├── Info.plist
    │   │       ├── MacOS
    │   │       │   └── Gopass UI Helper
    │   │       └── PkgInfo
    │   ├── Gopass UI Helper (GPU).app
    │   │   └── Contents
    │   │       ├── _CodeSignature
    │   │       │   └── CodeResources
    │   │       ├── Info.plist
    │   │       ├── MacOS
    │   │       │   └── Gopass UI Helper (GPU)
    │   │       └── PkgInfo
    │   ├── Gopass UI Helper (Plugin).app
    │   │   └── Contents
    │   │       ├── _CodeSignature
    │   │       │   └── CodeResources
    │   │       ├── Info.plist
    │   │       ├── MacOS
    │   │       │   └── Gopass UI Helper (Plugin)
    │   │       └── PkgInfo
    │   ├── Gopass UI Helper (Renderer).app
    │   │   └── Contents
    │   │       ├── _CodeSignature
    │   │       │   └── CodeResources
    │   │       ├── Info.plist
    │   │       ├── MacOS
    │   │       │   └── Gopass UI Helper (Renderer)
    │   │       └── PkgInfo
    │   ├── Mantle.framework
    │   │   ├── Headers
    │   │   ├── Mantle
    │   │   ├── Modules
    │   │   ├── Resources
    │   │   └── Versions
    │   │       ├── A
    │   │       │   ├── _CodeSignature
    │   │       │   │   └── CodeResources
    │   │       │   ├── Headers
    │   │       │   │   ├── Mantle.h
# ..
    │   │       │   │   └── NSValueTransformer+MTLPredefinedTransformerAdditions.h
    │   │       │   ├── Mantle
    │   │       │   ├── Modules
    │   │       │   │   └── module.modulemap
    │   │       │   └── Resources
    │   │       │       └── Info.plist
    │   │       └── Current
    │   ├── ReactiveCocoa.framework
    │   │   ├── Headers
    │   │   ├── Modules
    │   │   ├── ReactiveCocoa
    │   │   ├── Resources
    │   │   └── Versions
    │   │       ├── A
    │   │       │   ├── _CodeSignature
    │   │       │   │   └── CodeResources
    │   │       │   ├── Headers
    │   │       │   │   ├── EXTKeyPathCoding.h
# ..
    │   │       │   │   └── ReactiveCocoa.h
    │   │       │   ├── Modules
    │   │       │   │   └── module.modulemap
    │   │       │   ├── ReactiveCocoa
    │   │       │   └── Resources
    │   │       │       └── Info.plist
    │   │       └── Current
    │   └── Squirrel.framework
    │       ├── Headers
    │       ├── Modules
    │       ├── Resources
    │       ├── Squirrel
    │       └── Versions
    │           ├── A
    │           │   ├── _CodeSignature
    │           │   │   └── CodeResources
    │           │   ├── Headers
    │           │   │   ├── NSBundle+SQRLVersionExtensions.h
    │           │   │   ├── NSProcessInfo+SQRLVersionExtensions.h
    │           │   │   ├── SQRLDownloadedUpdate.h
    │           │   │   ├── SQRLUpdate.h
    │           │   │   ├── SQRLUpdater.h
    │           │   │   └── Squirrel.h
    │           │   ├── Modules
    │           │   │   └── module.modulemap
    │           │   ├── Resources
    │           │   │   ├── Info.plist
    │           │   │   └── ShipIt
    │           │   └── Squirrel
    │           └── Current
    ├── Info.plist
    ├── MacOS
    │   └── Gopass UI
    ├── PkgInfo
    └── Resources
        ├── am.lproj
        # ..
        └── zh_TW.lproj

154 directories, 194 files
```
