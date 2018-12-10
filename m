From: "sgraf812" <sgraf812@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cURL 7.62 in nixpkgs 18.09 broke sssd build
Date: Mon, 10 Dec 2018 17:30:10 +0000
Message-ID: <51106.c445901006@nixpkgs.nixlore.dev>
In-Reply-To: <51106@nixpkgs.nixlore.dev>
References: <51106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51106#issuecomment-445901006
X-GitHub-Login: sgraf812
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why, but although the derivation for `duplicate-case-values.diff` was 'compiled', it didn't actually build the derivation. Doing so manually with `nix-store -r /nix/store/<hash>-duplicate-case-value.diff.drv` does write the otherwise non-existent (not empty, that was an oversight) diff file.

But even when I restart the build for `sssd`, it doesn't seem to apply the patch. Here's the .drv for sssd, it doesn't even mention 'patch' or 'diff': https://pastebin.com/wn9YrpR0.
