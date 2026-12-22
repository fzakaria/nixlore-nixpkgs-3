From: "MrSom3body" <MrSom3body@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tasks-org: init at 15.15
Date: Tue, 22 Dec 2026 19:40:04 +0000
Message-ID: <518221.rc5022905529@nixpkgs.nixlore.dev>
In-Reply-To: <518221.patch.122a09c3db42@nixpkgs.nixlore.dev>
References: <518221@nixpkgs.nixlore.dev> <518221.patch.122a09c3db42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518221#discussion_r5022905529
X-GitHub-Login: MrSom3body
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222194004.iVAF45h3CO-p5DCYij_8FDKizetNPOlIM98_w_gh8Yk@z>

> diff --git a/pkgs/by-name/ta/tasks-org/package.nix b/pkgs/by-name/ta/tasks-org/package.nix

Something like this will be required for `x.y` releases, as the download always uses three-part versions rather than two:
```nix
fullVersion = if lib.length (lib.splitVersion version) == 2 then "${version}.0" else version;
```
