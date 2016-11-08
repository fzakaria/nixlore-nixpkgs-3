From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Folder in /etc: permissions
Date: Tue, 08 Nov 2016 17:57:24 +0000
Message-ID: <20258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20258
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using `environment.etc."xmonad/xmonad.hs".text = ''...'';` to place my xmonad config into `/etc`.
Now, I would like to use `/etc/xmonad` as my target for this configuration (I have a patch for XMonad that will trigger it to load from there).
The issue is that `/etc/xmonad` will be created with the permissions 755.
However, XMonad requires write access to function properly (it will place other files into the folder).
I can `sudo chmod 755 /etc/xmonad` by hand, but I want to do this declaratively.
Is there any way? I looked through `env.nix` and it allows me to `chmod` the file you create but not the intermediary folders.

In case this was confusing:
- `environment.etc."xmonad/xmonad.hs".text = ''...'';` creates `/etc/xmonad/xmonad.hs`
- `/etc/xmonad` is chmod 755, needs to be 777
- `environment.etc.*` only allow chmod on the file, not the folders
- (Currently) no way to do this? What am I missing?

Thank you :D

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20258
