From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: expose StreamLocalBindUnlink sshd config option
Date: Mon, 15 Oct 2018 13:23:48 +0000
Message-ID: <48447.c429850748@nixpkgs.nixlore.dev>
In-Reply-To: <48447@nixpkgs.nixlore.dev>
References: <48447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48447#issuecomment-429850748
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. The internal motivation that led to this PR being offered was forwards compatibility: If I added the flag to my configuration using `extraConfig` now, and a future version of nixpkgs added a separate option, that could potentially lead to a broken configuration; getting in front of that change was thus intended to reduce that window of potential breakage (by making it happen sooner rather than later).

If it's not likely to *ever* be accepted, then that motivation goes away.
