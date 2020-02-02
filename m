From: "ben0x539" <ben0x539@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: evolution repeatedly prompts for password
Date: Sun, 02 Feb 2020 05:33:13 +0000
Message-ID: <79075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79075
X-GitHub-Login: ben0x539
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

evolution asks for my password repeatedly. When it receives my password, it prints eg.

> (evolution:6337): e-data-server-ui-WARNING **: 21:15:49.357: credentials_prompter_store_credentials_cb: Failed to store source credentials: Error calling StartServiceByName for org.freedesktop.secrets: Failed to execute program org.freedesktop.secrets: No such file or directory

and then prompts me again soon after, sometimes every few seconds of actively using evolution.

**To Reproduce**
Steps to reproduce the behavior:
1. don't have gnome-keyring-daemon running
2. start evolution, sign into your IMAP account
3. use evolution for a while, like, browse through your folders and click a bunch of emails or something.

**Expected behavior**
evolution should need my password just once per session, or at least once per a few minutes.

**Screenshots**

![evolution-password-prompt](https://user-images.githubusercontent.com/24142/73603625-086cf700-453a-11ea-951e-3f6293f05812.png)

**Additional context**
I'm not running gnome. I think this is down to not having gnome-keyring-daemon running. I guess ideally evolution would arrange for gnome-keyring-daemon to be running if it requires it for its own proper functioning, but I don't know how to say that in nix. If I install and run gnome-keyring-daemon by hand, evolution behaves as expected.

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.98, NixOS, 20.03.git.8a9807f (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(ben): `""`
 - channels(root): `"nixos-20.03pre210422.8a9807f1941"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: gnome3.evolution
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79075
