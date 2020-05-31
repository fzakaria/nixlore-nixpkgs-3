From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: fix license
Date: Sun, 31 May 2020 14:45:04 +0000
Message-ID: <88804.c636480809@nixpkgs.nixlore.dev>
In-Reply-To: <88804@nixpkgs.nixlore.dev>
References: <88804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88804#issuecomment-636480809
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@anmonteiro it seems this was once necessary, as cockroachdb was very sensitive to slightly differing clocks. Did you read the long comment section in `nixos/tests/cockroachdb.nix`?

On master, I tried removing all the chrony parts and immediately was able to get nodes kicked out of the cluster:
> clock synchronization error: this node is more than 500ms away from at least half of the known nodes (0 of 1 are within the offset)

I didn't try on your PR. Are you aware of any changes done in cockroachdb 20.x regarding that?
