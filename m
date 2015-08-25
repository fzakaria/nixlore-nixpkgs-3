From: "noqqe" <noqqe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fixed: mlmmj-recieve: No such file or directory
Date: Tue, 25 Aug 2015 13:30:52 +0000
Message-ID: <9439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9439
X-GitHub-Login: noqqe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

currently the mlmmj service does not work because of a wrong path in the module.
```
Aug 25 13:16:47 hostname local[48781]: fatal: execvp /nix/store/jb0l4ahlsdx7ldfawi42vkqra68vj0p3-mlmmj-1.2.18.1/mlmmj-receive: No such file or directory
Aug 25 13:16:47 hostname postfix/local[48780]: 7FFB284835A0: to=<mail@example.org>, relay=local, delay=0.03, delays=0.02/0/0/0, dsn=4.3.0, status=deferred (temporary failure. Command output: local: fatal: execvp /nix/store/jb0l4ahlsdx7ldfawi42vkqra68vj0p3-mlmmj-1.2.18.1/mlmmj-receive: No such file or directory )
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9439
base-commit: 97dada000580870dc18adb6a6ec7cd20a33f1eb7
