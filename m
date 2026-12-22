From: "bodharma" <bodharma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/pam: start lastlog2-import with multi-user.target
Date: Tue, 22 Dec 2026 20:20:12 +0000
Message-ID: <606113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606113
X-GitHub-Login: bodharma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refs #495691

```diff
- wantedBy = [ "default.target" ];
+ wantedBy = [ "multi-user.target" ];
```

## Things done

- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).
- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] [NixOS tests](https://github.com/NixOS/nixpkgs/tree/master/nixos/tests) — `nixosTests.pam-lastlog`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/606113
base-commit: 586c689e275448a0fe49299a480a32900f77a0a1
