From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zram-generator: use nix-update-script, update Cargo.lock
Date: Sat, 19 Dec 2026 22:36:43 +0000
Message-ID: <604827.rc4990279912@nixpkgs.nixlore.dev>
In-Reply-To: <604827.rc4990257792@nixpkgs.nixlore.dev>
References: <604827@nixpkgs.nixlore.dev> <604827.rc4990257792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604827#discussion_r4990279912
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zr/zram-generator/package.nix b/pkgs/by-name/zr/zram-generator/package.nix

Hm, now that i think about it that doc should probably also be adjusted to point to `finalAttrs`, because overriding and changing the log file used to fetch cargo vendor stuff won't actually update the cargo lock linked into place, that *will* cause issues... I can do a doc PR for that.
