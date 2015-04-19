From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ddclient: Fix capitalization of systemd unit keys
Date: Sun, 19 Apr 2015 09:36:05 +0000
Message-ID: <7461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7461
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This avoids the following warning:

```
Apr 19 10:53:48 xen systemd[1]: [/nix/store/...-unit-ddclient.service/ddclient.service:19] Unknown lvalue 'type' in section 'Service'
```

As `Type=simple` is the default in systemd, this shouldn't have any
functional changes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7461
base-commit: b7b661f05fb0c3545a5760f0c1509482fe2cc0bb
