From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vulkan setup instructions
Date: Fri, 21 Dec 2018 19:00:38 +0000
Message-ID: <52639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52639
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I have been trying to setup vulkan for a while as there are no instruction in the manual.
It seems the following packages are needed (besides mesa or another driver): 

  * vulkan-loader
  * vulkan-validation-layers
  * vulkan-tools

After installing these vulkaninfo still doesn't find the ICD
file though. Running an strace I noticed it looked for these directories:
```
/etc/xdg/vulkan/icd.d
/etc/vulkan/icd.d
/etc/profiles/per-user/$USER/share/vulkan/icd.d
/etc/profiles/per-user/$USER/etc/xdg/vulkan/icd.d
/nix/var/nix/profiles/default/etc/xdg/vulkan/icd.d
/nix/var/nix/profiles/default/share/vulkan/icd.d
/run/current-system/sw/share/vulkan/icd.d
/run/current-system/sw/etc/xdg/vulkan/icd.d
$HOME/.local/share/vulkan/icd.d
$HOME/.nix-profile/share/vulkan/icd.d
$HOME/.nix-profile/etc/xdg/vulkan/icd.d
```
none of which exist on my machine. 
I figured it was XDG_DATA_DIRS so I fixed by setting

```
environment.variables = {
  XDG_DATA_DIRS = lib.mkForce "/run/opengl-driver/share:$XDG_DATA_DIRS";
};
```
Now everything seems to work as expected.

I think this operation could be automated in a configuration option or at least some informationin the manual on vulkan is in order. What do you think?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52639
