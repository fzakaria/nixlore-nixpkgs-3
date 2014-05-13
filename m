From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Permission denied: /tmp/env-vars when using nix-shell
Date: Tue, 13 May 2014 11:02:10 +0000
Message-ID: <2633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2633
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/tmp/env-vars is owned by the user that started nix-shell. If another user starts nix-shell, it fails:

```
bash: /tmp/env-vars: Permission denied
```

Also it is troublesome if the same user uses nix-shell in multiple sessions since /tmp/env-vars is global.
The /tmp/env-vars should be per nix-shell.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2633
