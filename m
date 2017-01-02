From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unity3d permission error
Date: Mon, 02 Jan 2017 11:03:32 +0000
Message-ID: <21579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21579
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Unity seems to have some thoughts on the sandbox file's permissions: 

```
Chromium Embedded Framework requires that the file '/nix/store/r911yc6y8yvw9s5ifrf7sxlgavzkc5qh-unity-editor-5.3.5f1/opt/Unity/Editor/chrome-sandbox' is owned by root and has permissions 4755.
```

![2017-01-02-115549_543x160_scrot](https://cloud.githubusercontent.com/assets/31167/21588052/0a32b044-d0e3-11e6-82be-c18f942b80c4.png)

### Steps to reproduce

```
% nix-shell -p unity3d --command unity-editor
```

## Technical details

* System: 1fa75a5bb7cdb9f2413d8b20726ce69523bfe4c6
* Nix version: 1.11.4
* Nixpkgs version: `"17.03.git.b02e6cc70d"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21579
