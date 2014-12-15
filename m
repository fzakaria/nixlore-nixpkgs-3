From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] disable verbose logging for XServer, fixes #4333
Date: Mon, 15 Dec 2014 18:01:30 +0000
Message-ID: <5346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5346
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current options for the XServer produce a huge amount of log messages. The server produces around 70-80 messages per minute. The most messages look like this:

```
display-manager-start[1846]: GetModeLine - scrn: 0 clock: 75200
display-manager-start[1846]: GetModeLine - hdsp: 1366 hbeg: 1414 hend: 1478 httl: 1582
display-manager-start[1846]: vdsp: 768 vbeg: 772 vend: 779 vttl: 792 flags: 9
```

Since theses messages aren't very useful, I propose to remove the
`-logverbose` and `-verbose` options from the XServer arguments.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5346
base-commit: 5d67b17901ff2c9a18647bd9453c6b0d4294b875
