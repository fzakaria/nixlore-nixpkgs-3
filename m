From: "reardencode" <reardencode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tarsnap service cannot archive computed paths
Date: Sat, 17 Nov 2018 14:58:23 +0000
Message-ID: <50502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50502
X-GitHub-Login: reardencode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm configuring Tarsnap on my new NixOS system, and would like to be able to include a shell-computed path in the archive. In particular, I'd like to Tarsnap from the most recent ZFS snapshot in the `.zfs` magic directory. (As recommended [here](https://www.tarsnap.com/tips.html)).

## Technical details
Because the `services.tarsnap.archives.<name>.directories` configuration is of type `path[]` I can't stick a shell replacement in there.
To keep the niceness of type checking for most users, perhaps we could add an `extraArgs` configuration that would be of type `string[]` and inserted before `directories` on the `tarsnap` command-line?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50502
