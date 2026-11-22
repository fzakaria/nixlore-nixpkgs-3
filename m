From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/netbird: fix automated login and config.d changes on switch
Date: Sun, 22 Nov 2026 12:53:12 +0000
Message-ID: <591723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591723
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261122125312.5xizQeRYMyB0l_vEUy3BlrWnDEjyMzBevV1nklBHgjY@z>

This PR fixes two problems with the automated login and with applying changes to config.d in the NetBird NixOS module.

### Commit 1: nixos/netbird: retry the automated login after LoginFailed

**Problem:**

The login script so far waits for the states `NeedsLogin` or `Connected`.

After a failed `netbird up`, however, the daemon reports `LoginFailed`. This can happen, for example, when the management server is not reachable or rejects the key in use.

In this state the script keeps waiting indefinitely. The unit hangs, and with it `nixos-rebuild switch`.

**Solution:**

* `LoginFailed` is treated like `NeedsLogin`.
* `netbird up` is retried every 15 seconds until the client reaches the status `Connected`.
* `TimeoutStartSec` is set to 10 minutes via `mkDefault`, so that a login that keeps failing does not block the system switch indefinitely.

**Testing note:**

This behaviour is not covered directly by the VM test. Without a management server the client only reports `Disconnected`, not `LoginFailed`. The management module also requires an OIDC provider.

The same script has been running on my own hosts since October 2026.

### Commit 2: nixos/netbird: start the automated login on switch

**Problem:**

The login unit so far is only wanted by `netbird-<name>.service`.

If the automated login is enabled while the NetBird client is already running, `nixos-rebuild switch` does not start the login unit. This can happen, for example, when the setup key is only added after the first deployment.

The login unit then only runs at the next restart of the client.

**Solution:**

The unit is additionally wanted by `multi-user.target`.

On a client that is already registered, the script sees the status `Connected` and exits immediately.

### Commit 3: nixos/netbird: restart the client when its config.d changes

**Problem:**

Files under `config.d/*.json` are so far only merged into `config.json` during `preStart`.

When `services.netbird.clients.<name>.config` changes, the client is not restarted automatically. The new settings therefore only take effect after a reboot.

**Solution:**

`restartTriggers` is set to `50-nixos.json`, so that changes to the generated configuration trigger a restart of the client.

### Commit 4: Test

The NixOS test is extended with a new node `switch` with two specialisations:

* Enable the automated login afterwards: the login unit must be started on switch.
* Change the configuration: the NetBird client must be restarted and `config.json` must contain the new value.

In addition, counter-checks are run in which one of the two module fixes is missing.

For the login unit, the test sets a short `TimeoutStartSec`, because a successful login is not possible in the test environment.

### Tests

The NixOS test passes with all four commits.

| Test variant | Result |
|---|---|
| All four commits | Passed (107 seconds) |
| Only the test, without commits 1–3 | Failed at the subtest "switch starts a login enabled while the client runs" |
| Without commit 3 | Subtest 1 passed, subtest "switch restarts the client when its config.d changes" failed |

So each counter-check fails exactly at the behaviour that the corresponding module fix addresses.

### AI assistance

This change was made with the assistance of Claude Code (Claude Opus 5.5). All four commits carry the corresponding `Assisted-by` trailer.

This description was written by me in German and machine-translated into English with Claude Code.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/591723
base-commit: 12177be8a22ca1e148c5870ebc7fefbb7e16cb8c
