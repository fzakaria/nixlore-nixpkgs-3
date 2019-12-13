From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: compress make-ext4-fs with zstd
Date: Fri, 13 Dec 2019 22:23:23 +0000
Message-ID: <75592.r332142330@nixpkgs.nixlore.dev>
In-Reply-To: <75592@nixpkgs.nixlore.dev>
References: <75592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75592#pullrequestreview-332142330
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it is, this breaks the API of `make-ext4-fs.nix`.

I do not know what is our guarantee with internal~ish builders like those.

This could be fixed by adding a `compressed ? false` param to the builder. the main difference would be that `bzip2` invocation is not used, but rather a `cp`.
