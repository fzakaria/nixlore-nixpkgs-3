From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jitsi-meet-electron: init at 2.0.0
Date: Fri, 10 Apr 2020 15:35:35 +0000
Message-ID: <84898.c612083275@nixpkgs.nixlore.dev>
In-Reply-To: <84898@nixpkgs.nixlore.dev>
References: <84898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84898#issuecomment-612083275
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to package $pname but I am stuck at the point where running the binary ends up with the following:
> 
> ```
> Error launching app
> Unable to find Electron app at /nix/store/kr1wxwv7j8r0nz8vcy5lbzal1gapbw7f-jitsi-meet-electron-2.0.5/share/jitsi-meet-electron
> 
> Cannot find module '/nix/store/kr1wxwv7j8r0nz8vcy5lbzal1gapbw7f-jitsi-meet-electron-2.0.5/share/jitsi-meet-electron'
> Require stack:
> - /nix/store/3cbprqw7nvnp8imp8y5ih24d8x556vpn-electron-8.0.0/lib/electron/resources/default_app.asar/main.js
> - 
> ```
> 
> Maybe someone with more Electron experience can help me here?
> 
> The directory under `..../share/jitsi-meet-electron` contains the following:
> 
> ```
> ./resources/app.asar
> ./locales/*.pak
> ```

Your ` --add-flags` in the wrapper needs to be directly to the asar archive file.
