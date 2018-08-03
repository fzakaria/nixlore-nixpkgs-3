From: "mankyKitty" <mankyKitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions: Script to generate Nix for "latest" version of all installed vscode extensions
Date: Fri, 03 Aug 2018 05:59:33 +0000
Message-ID: <44292.c410153153@nixpkgs.nixlore.dev>
In-Reply-To: <44292@nixpkgs.nixlore.dev>
References: <44292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44292#issuecomment-410153153
X-GitHub-Login: mankyKitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer I'm happy to do that, but I'm not familiar with the `updateScript` property so just to check..

In here somewhere: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/with-extensions.nix#L69

I would add something like:
```
updateScript = ../../../misc/vscode-extensions/update_installed_exts.sh;
```
Or would I need to link the script in during the derivation install phase so it can just be:
```
updateScript = ./update_installed_exts.sh;
```

Apologies, still learning the ropes. :)
