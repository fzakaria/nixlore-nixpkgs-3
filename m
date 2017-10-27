From: "ScottFreeCode" <ScottFreeCode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcc nix expression file syntax error
Date: Fri, 27 Oct 2017 14:46:18 +0000
Message-ID: <30834.c339992511@nixpkgs.nixlore.dev>
In-Reply-To: <30834@nixpkgs.nixlore.dev>
References: <30834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30834#issuecomment-339992511
X-GitHub-Login: ScottFreeCode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, that was it -- had to `nix-channel --rollback` in order for `nix-env -qa nix` or `nix-env -u nix` to work, but then I was able to see 1.11.15 and 1.12pre... in `nix-env -qa nix` and upgrading to 1.11.15 was sufficient.

Thanks!!

Tangentially: I usually use `nix-env -qc` to check for available updates, but that never showed me newer 1.11.x entries, only the 1.12pre... entry; is it possible to make `nix-env -qc` ignore pre versions (e.g. by providing some additional flag to the command)?
