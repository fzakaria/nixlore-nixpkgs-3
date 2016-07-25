From: "polendri" <polendri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: syncthing service failing to start (no ExecStart written to syncthing.service)
Date: Mon, 25 Jul 2016 01:18:29 +0000
Message-ID: <17244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17244
X-GitHub-Login: polendri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I hadn't updated my server in a month or so and have since updated it for syncthing 0.14. Now it will not start because the syncthing.service file does not have ExecStart content written to it.

I've looked at the source for the service and it looks fine to my non-expert eyes, so I'm not sure what's going wrong here.
### Steps to reproduce

My configuration for syncthing looks like this:

```
    syncthing = {
      enable = true;
      dataDir = "/path/to/data/dir";
    };
```

I tried explicitly setting `systemService = true` as well but this had no effect.
## Technical details
- System: 16.09pre87381.ddb7588 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre87381.ddb7588"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17244
