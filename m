From: "dylex" <dylex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt59.qtwebkit fails: getting wrong src param
Date: Thu, 12 Jul 2018 02:42:40 +0000
Message-ID: <43401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43401
X-GitHub-Login: dylex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On current master, building qt59.qtwebkit fails with a bizarre error:

```
unpacking sources
unpacking source archive /nix/store/h65ibmjyrm432xbnxydc5xrc8sxwx8hq-src-1.18
source root is src-1.18
patching sources
applying patch /nix/store/fdmxq8vqaxz2isld3rq682v01fwcss18-qtwebkit.patch
can't find file to patch at input line 5
```

This is apparently because the src param to qtwebkit is coming from the new `version-management/src` package rather than the qt settings.

### Steps to reproduce

nix-build -A qt59.qtwebkit

Removing the `src ? null` param from the qtwebkit module fixes the problem (though may break other qt versions).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43401
