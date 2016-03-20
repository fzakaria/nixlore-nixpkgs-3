From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildRustPackage does not execute unpackPhase
Date: Sun, 20 Mar 2016 12:45:00 +0000
Message-ID: <14076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14076
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need to define `unpackPhase` since the sources are in a subdirectory, but it appears `buildRustPackage` just ignores it entirely. I tried patching it in, but it's not working and I'm running out of ideas.

Diff to reproduce: https://gist.githubusercontent.com/jgillich/efa27aa93ab76c6e07cd/raw/220309ea5eaa2ddc8cba4d88dcfc921d5fd151e4/gistfile1.txt

Then just `nix-env -iA diesel` and it **should** fail at `unpackPhase = "false";` - unfortunately it doesn't.

cc @wizeman @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14076
