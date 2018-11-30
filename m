From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: borgbackups.jobs.<name>.paths is mandatory, and shouldn't be
Date: Fri, 30 Nov 2018 03:21:38 +0000
Message-ID: <51267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51267
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

c.f. https://github.com/NixOS/nixpkgs/blob/c1acb5ce6d8472891d3748e86ac0ff0f17de4ed9/nixos/modules/services/backup/borgbackup.nix#L193

If using --patterns-from, all of the paths to back up are (or can be) read from the pattern file, and specifying paths on the command line is optional. But the nixos configuration won't let you omit the paths, and since they aren't stored in a variable you can't even do something awkward with preHook or preCreate to unset them.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51267
