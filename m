From: "jtraue" <jtraue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tests/taskserver fails
Date: Mon, 06 Apr 2020 20:11:08 +0000
Message-ID: <84507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84507
X-GitHub-Login: jtraue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
nixos/tests/taskserver does not succeed. The test has failed for a while: https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.taskserver.x86_64-linux

**To Reproduce**
`nix-build nixos/tests/taskserver.nix`

**Expected behavior**
The test should pass.

**Additional context**
The two subtests fail with the following message:
```
error: command `su - bar -c 'gnutls-cli --x509cafile=/home/bar/.task/keys/ca.cert --x509keyfile=/home/bar/.task/keys/private.key --x509certfile=/home/bar/.task/keys/public.cert --port=53589 server < /dev/null'' unexpectedly succeeded 
```
These tests address the deletion of users and organizations. They check that certificates are revoked when a user/organization is deleted and fail because the certificates continue to exist. The delete functionality is not part of the taskserver package - it comes from `nixos/modules/services/misc/taskserver/helper-tool.py`.

/cc @tfc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84507
