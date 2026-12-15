From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioimaplib: use pytest 9.1
Date: Tue, 15 Dec 2026 22:03:23 +0000
Message-ID: <602880.c7751323206@nixpkgs.nixlore.dev>
In-Reply-To: <602880@nixpkgs.nixlore.dev>
References: <602880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602880#issuecomment-7751323206
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 602880`
Commit: `9a55873abb5ef8f1a554a9a4218e8a78f4bc8a5c`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- python315Packages.aioimaplib

  ✅ 2 packages built:

- python314Packages.aioimaplib
- tests.home-assistant-components.imap

---

python315Packages.aioimaplib
<pre>
tests/test_imapserver_imaplib2.py::test_idle
tests/test_imapserver_imaplib2.py::test_login_twice
  /nix/store/za240k07czcqa16k9bl39wqw1zcq6sh7-python3.15-imaplib2-3.6/lib/python3.15/site-packages/imaplib2/imaplib2.py:389: DeprecationWarning: setDaemon() is deprecated, set the daemon attribute instead
    self.inth.setDaemon(True)

tests/test_imapserver_imaplib2.py::test_idle
tests/test_imapserver_imaplib2.py::test_login_twice
  /nix/store/za240k07czcqa16k9bl39wqw1zcq6sh7-python3.15-imaplib2-3.6/lib/python3.15/site-packages/imaplib2/imaplib2.py:1747: DeprecationWarning: currentThread() is deprecated, use current_thread() instead
    threading.currentThread().setName(self.identifier + &#x27;handler&#x27;)

tests/test_imapserver_imaplib2.py::test_idle
tests/test_imapserver_imaplib2.py::test_login_twice
  /nix/store/za240k07czcqa16k9bl39wqw1zcq6sh7-python3.15-imaplib2-3.6/lib/python3.15/site-packages/imaplib2/imaplib2.py:1747: DeprecationWarning: setName() is deprecated, set the name attribute instead
    threading.currentThread().setName(self.identifier + &#x27;handler&#x27;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_imapserver_imaplib.py::test_fetch_one_messages_by_uid_encoding_cp1252 - assert b&#x27;charset=&quot;cp1252&quot;&#x27; in b&#x27;MIME-Version: 1.0\nContent-Type: text/plain...
==== 1 failed, 155 passed, 1 skipped, 3 deselected, 1078 warnings in 2.89s =====</pre>
