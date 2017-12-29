From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Don't rely on PIDs in nixos-container, use machinectl IDs instead
Date: Fri, 29 Dec 2017 15:32:13 +0000
Message-ID: <33171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33171
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/32992#discussion_r158586048 we identified that using PIDs to control (especially, terminate) `nixos-container`s poses the risk of PID reuse.

A better approach would be to use some form of UUID provided by `machinectl`.

I suspect that we can use the machinectl `Id` field for that:

```
# machinectl show 'mycontainer'
Name=mycontainer
Id=60939bffcd1649b0964c08ca95bccb0c
...
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33171
