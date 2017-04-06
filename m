From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Slack blank window
Date: Thu, 06 Apr 2017 18:46:13 +0000
Message-ID: <24685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24685
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

With slack-2.5.1 and slack-2.5.2, starting slack results in a blank window with only the menu.

There is an error in the `~/.config/Slack/logs/renderer-\d+.log` file that must be the issue: `Error: libxkbfile.so.1: cannot open shared object file: No such file or directory`. Full log: https://gist.github.com/98e4f710f3679ac6fb7d9a6540c0bbc9

/cc @fooblahblah @Kendos-Kenlen @FaustXVI

### Steps to reproduce

```
$ nix-env -iA nixos.slack
$ slack
```

## Technical details

* System: 17.09.git.f18a600 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.7
* Nixpkgs version: 17.09pre104936.b0d07aa894

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24685
