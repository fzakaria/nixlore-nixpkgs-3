From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS testing framework does not log stdout
Date: Mon, 16 Oct 2017 18:13:21 +0000
Message-ID: <30478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30478
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I noticed that the NixOS testing framework does not log stdout from commands in testScript. It only logs stderr. What is the reason for this? Seems to me like logging stdout too is a good idea.

1. It would have made it obvious that the installer tests were sometimes hanging due to "parted" asking for user input (ref. 0ff4bb5f875afe8eb208bbabb3f52dc29539d2bc)
2. It might eliminate all the manual redirection currently being done: ```git grep ">&2" nixos/tests``` (I presume this is simply a workaround due to how things work today)

Thoughts?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30478
