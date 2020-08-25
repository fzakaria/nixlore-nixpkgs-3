From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: Sign systemd boot EFI images for secure booting.
Date: Tue, 25 Aug 2020 14:57:06 +0000
Message-ID: <53901.c680076996@nixpkgs.nixlore.dev>
In-Reply-To: <53901@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901#issuecomment-680076996
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could use the current state of the branch, but that comes with the disadvantage that it's over a year old now and you'll get over-a-year-old software (without security patches from that period) correspondingly. If you're willing to put the effort in to rebase it on current master (which will take at least a basic understanding of nix syntax so you can work out how to fix the conflicts), you can then build your system from it by passing `-I nixpkgs=$path/to/your/nixpkgs` to `nixos-rebuild`. Otherwise no, it's not available yet.
