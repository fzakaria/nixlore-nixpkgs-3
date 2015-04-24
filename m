From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bedrock: fix install phase
Date: Fri, 24 Apr 2015 15:21:49 +0000
Message-ID: <7538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7538
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using the current master version, I get the following error message:
``` coq
Coq < Require Import Bedrock.
Error: The file /nix/store/.../lib/coq/8.4/user-contrib/Bedrock/src/Bedrock.vo contains library
Bedrock.Bedrock and not library Bedrock.src.Bedrock
```
This patch removes the extra `src` directory so that the library path matches the file path.

cc @jwiegley  maintainer

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7538
base-commit: e610f41583c63b96fa8323f0c52cd4f117b3f6bf
