From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging Unity3D
Date: Sun, 18 Oct 2015 09:54:02 +0000
Message-ID: <10452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10452
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm stuck trying to package unity3d, I got the the point where it runs, but it shows this error:

![Chromium Embedded Framework requires that the file '/nix/store/fg8fyyf8f5n3jr9l9jb4vwwmlgp809gi-unity-editor-5.1.0f3/opt/Unity/Editor/chrome-sandbox' is owned by root and has permissions 4755](http://jb55.com/s/unity3d-chrome-sandbox.png)

I thought this would be an easy fix, but I soon discovered [setting setuid on executables is impossible in the nix store](https://github.com/NixOS/nixos/blob/5f444a4d8d49a497bcfabe2544bda264c845653e/modules/security/setuid-wrappers.nix#L30)

So I went ahead and added unity3d to my system configuration and added `chrome-sandbox` to `security.setuidPrograms`.

Here's the problem. It looks like unity3d is hardcoded to look for chrome-sandbox in the same directory as it, which happens to be the nix store, so I always get the above error even after I delete chrome-sandbox from the directory.

Is there any way to get unity to use the chrome-sandbox in /var/setuid-wrappers/chrome-sandbox? Is there a trick I can use to make this work? Symbolic links don't work because it seems to be checking the permissions on the link itself, which can't have setuid because it's in the nix store. I've been banging my head at this for about 6 hours now so I might be missing something obvious.

my progress so far is here: https://github.com/jb55/nixpkgs/commits/unity3d

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10452
