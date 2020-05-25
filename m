From: "moinessim" <moinessim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/18]_vscode-utils/vscodeEnv:_add_vscodeWithConfigu?= =?utf-8?q?ration,_vscodeExts2nix_a=E2=80=A6?=
Date: Mon, 25 May 2020 23:15:55 +0000
Message-ID: <76427.c633739601@nixpkgs.nixlore.dev>
In-Reply-To: <76427@nixpkgs.nixlore.dev>
References: <76427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76427#issuecomment-633739601
X-GitHub-Login: moinessim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a use example:
```nix
    let  
        personal-extensions-file = ./personal-extensions.nix;
    in
    vscodeEnv {
        nixExtensions = import ./extensions.nix 
          ++ (
                    if builtins.pathExists personal-extensions-file 
                    then import personal-extensions-file else []
                );
        mutableExtensionsFile = ./mutable-extensions.nix; 
        settings = 
        {
          "FSharp.useSdkScripts" = true;
        };
      }
```
