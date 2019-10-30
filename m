From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Anki_2.1.15_fails_to_launch_on_19.09_with_=E2=80=9CError_loadin?= =?utf-8?q?g_graphics_driver=E2=80=A6=E2=80=9D?=
Date: Wed, 30 Oct 2019 16:43:59 +0000
Message-ID: <72311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72311
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When you launch Anki (2.1.15) on 19.09 it crashes with “Error loading graphics driver…” and you are left with the following in your terminal:

```
> anki
qt: WebEngineContext used before QtWebEngine::initialize() or OpenGL context creation failed.
Aborted (core dumped)
```

**To Reproduce**
Steps to reproduce the behavior:
1. Run NixOS 19.09
2. Install and launch Anki
3. Observe crash

**Expected behavior**
Launching Anki successfully.

**Additional context**
Just to make sure I removed my local Anki decks, but this had no effect on the issue.

**Metadata**

```
> nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.69, NixOS, 19.09.976.c75de8bc12c (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.976.c75de8bc12c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72311
