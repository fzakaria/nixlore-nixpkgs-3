From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapper: create subvols automatically
Date: Sat, 19 Dec 2026 13:19:50 +0000
Message-ID: <368449.c7867759871@nixpkgs.nixlore.dev>
In-Reply-To: <368449@nixpkgs.nixlore.dev>
References: <368449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368449#issuecomment-7867759871
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219131950.5xtlTPxw0Hwrc1lEN27ZebeuDPtHw9QBnJBVYNxqK8k@z>

> @merrkry IMHO the details (owner/group/mode/qgroup) of the `.snapshot` directory should be configurable or, at the very least, there should be a way to disable adding the tmpfiles rule if one wants to DIY.

IIRC snapper refuses to operate (at least add new snapshots) if the .snapper folder is not owned by root. Not sure if it enforces a group or directory modes, but those are good defaults.
We can add a toggle to not do the automatic handling, but I guess the ownership/permissions can be fixed.
