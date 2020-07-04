From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass-ui: init at 0.7.0
Date: Sat, 04 Jul 2020 03:52:06 +0000
Message-ID: <86169.rc449735585@nixpkgs.nixlore.dev>
In-Reply-To: <86169.rc446636904@nixpkgs.nixlore.dev>
References: <86169@nixpkgs.nixlore.dev> <86169.rc446636904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86169#discussion_r449735585
X-GitHub-Login: sikmir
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

Great, build passed now!
What's about running:
* If I run  `result/Applications/Gopass\ UI.app/Contents/MacOS/Gopass\ UI` - nothing happens, but running `result/Applications/Gopass\ UI.app/Contents/MacOS/Gopass\ UI result/Applications/Gopass\ UI.app/Contents/Resources/app.asar` works for me.
* 'bin' and 'share' folders are not needed on darwin:
```
$ ls -la result
result/
├── Applications
│   └── Gopass\ UI.app
...
├── bin
│   └── Gopass\ UI -> ../../pmqygq1wahi9zh83p1fmxmaws75l4zf2-electron-7.3.1/Applications/Electron.app/Contents/MacOS/Electron
└── share
    ├── applications
    │   └── gopass-ui.desktop
    └── icons
...
```
