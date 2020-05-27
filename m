From: "ersinakinci" <ersinakinci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: nixos: update system.stateVersion disclaimer
Date: Wed, 27 May 2020 20:30:47 +0000
Message-ID: <74138.c634922702@nixpkgs.nixlore.dev>
In-Reply-To: <74138@nixpkgs.nixlore.dev>
References: <74138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74138#issuecomment-634922702
X-GitHub-Login: ersinakinci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I created https://github.com/NixOS/nixpkgs/issues/88948 not knowing that this PR already existed.

I think that this PR moves in the right direction, but I would make two suggestions:

1. The updated comment doesn't explain _why_ `stateVersion` should never need to change. OTOH, that setting's description does it quite well: https://github.com/NixOS/nixpkgs/blob/147aded7df024288a387e1dde290f79f964e41bf/nixos/modules/misc/version.nix#L56-L73 Why don't we simply use this description as the comment? IMHO, the description should first be updated to make it a little more beginner-friendly as it assumes a high level of knowledge about NixOS' internal structure (e.g., "You should only bump this option, if you are sure that you can or have migrated all state on your system which is affected by this option").
2. We should get rid of the "`Did you read the comment?`" parenthetical. At best, it has a bad doc smell--if you have to tell the reader to reread the previous section, there's a more fundamental problem. At worst, it has a somewhat passive-aggressive tone and could even be interpreted as condescending toward the reader.
