From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Visual Studio Code Live Share does not function (missing libstdc++)
Date: Mon, 22 Mar 2021 02:01:22 +0000
Message-ID: <41189.c803712768@nixpkgs.nixlore.dev>
In-Reply-To: <41189@nixpkgs.nixlore.dev>
References: <41189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41189#issuecomment-803712768
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jraygauthier Your instructions don't seem to work as of some recent Nixpkgs commit (presumably https://github.com/NixOS/nixpkgs/commit/ea677101b70ff77e70b8bc89f77b39416cdbcaf5, but haven't tested an older commit yet) - as I can't get the extension working anymore.

I'm trying with 2 different configurations:
1. Using `home-manager`'s `vscode.extensions` list, which successfully installs the extension, but it does not function. (can provide logs if required)
2. Then, I saw your comment, and specified `pkgs.vscode-with-extensions.override { vscodeExtensions = with pkgs.vscode-extensions; [ ms-vsliveshare.vsliveshare ]; }` as the package to use, but was greeted with this error:
```
error: attribute 'pname' missing

       at /nix/store/bmf3jwgp67ixy8imw41rl68kmnhc1r4p-source/modules/programs/vscode.nix:9:17:

            8|
            9|   vscodePname = cfg.package.pname;
             |                 ^
           10|
```

Does anyone know a fix? Been trying to get this single extensions to work for an hour at this point :sweat_smile:

cc @deviant as they've been fixing the extension it seems (great work by the way!)
