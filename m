From: "gomain" <gomain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 'Permission denied' error when 'postBuild' script create file in '$out/share/bash-completion/completions/'
Date: Sat, 01 Feb 2020 05:08:10 +0000
Message-ID: <78990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78990
X-GitHub-Login: gomain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I use an overlay to define all my profile packages in one place. Some of my installed packages don't generate bash-completions upon install. So I add a `postBuild` attribute containing the required script.

All is fine when **none** of the installed packages generate any completions.

When one of the installed package (tmux) **dose** generate a  completion, i.e. generates a file in `$out/share/bash-completion/completions/`, scripts that attempt to create a file in that directory in `postBulid` fails with a 'Permission denied' error.

**To Reproduce**
This is my, simplified, overlay:
```nix
self: super:
{
  my-nix-env = with self; # self is nixpkgs
    buildEnv {
      name = "my-nix-env";
      paths = [
        #
        # other packages hidden
        #
        tmux # causes rclone completion installment below to fail
        rclone # rclone needs manual completion generation
      ];
      postBuild = ''
        echo "...mkdir -p $out/share/bash-completion/completions/..."
        mkdir -p $out/share/bash-completion/completions/
        echo "...install rclone completions..."
        $out/bin/rclone genautocomplete bash $out/share/bash-completion/completions/rclone
      '';
    };
}
```

**Expected behavior**
Manually created completion file is created and `nix-env -i ...` succeeds. Had 'tmux' been removed, the install would succeed as expected.

**Screenshots**
![nix-env-i-permmission-denied](https://user-images.githubusercontent.com/4217249/73587108-bd2af800-44e9-11ea-8226-7d9201ad5f81.jpg)

**Additional context**
Nixos running in VirtualBox, probably not relevant. 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.93, NixOS, 19.09.1806.b047b7315d8 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(joe): `"nixpkgs-20.03pre211021.690dd986b23"`
 - channels(root): `"nixos-19.09.1806.b047b7315d8"`
 - channels(gomain): `"nixpkgs-20.03pre197053.d08a7431561"`
 - nixpkgs: `/home/joe/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78990
