From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/mautrix: unify bridge modules
Date: Fri, 11 Dec 2026 22:55:06 +0000
Message-ID: <581772.c7637784167@nixpkgs.nixlore.dev>
In-Reply-To: <581772@nixpkgs.nixlore.dev>
References: <581772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581772#issuecomment-7637784167
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211225506.3dWHod0LlFXKUbdWsRJ0fc25xW27VfK20vAMQi0-al4@z>

All tests, were tested with: 
```bash
$ NIXPKGS_ALLOW_INSECURE=1 nom build --impure .#nixosTests.mautrix-discord .#nixosTests.mautrix-meta-sqlite .#nixosTests.mautrix-meta-postgres  .#nixosTests.mautrix-signal .#nixosTests.mautrix-telegram .#nixosTests.mautrix-whatsapp
┏━ Dependency Graph with 6 roots:
┃ ✔ vm-test-run-mautrix-discord ⏱ 1m2s
┃ ✔ vm-test-run-mautrix-meta-postgres ⏱ 53s
┃ ✔ vm-test-run-mautrix-meta-sqlite ⏱ 1m10s
┃ ✔ vm-test-run-mautrix-signal ⏱ 56s
┃ ✔ vm-test-run-mautrix-telegram ⏱ 51s
┃ ✔ vm-test-run-mautrix-whatsapp ⏱ 54s
┣━━━ Builds
┗━ ∑ ⏵ 0 │ ✔ 6 │ ⏸ 0 │ Finished at 23:29:08 after 3m29s
```

And this PR is currently applied to my production system, working well.
