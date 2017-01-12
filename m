From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell --pure: non-POSIX locales do not work (by default)
Date: Thu, 12 Jan 2017 18:54:53 +0000
Message-ID: <21820.c272249019@nixpkgs.nixlore.dev>
In-Reply-To: <21820@nixpkgs.nixlore.dev>
References: <21820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21820#issuecomment-272249019
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One clarification: on non-nixos non-POSIX locales do not work at all unless unless user explicitly specifies LOCALE_ARCHIVE env var (it was my initial source of confusion).

Perhaps worth adding it to https://github.com/NixOS/nix/blob/master/scripts/nix-profile.sh.in
