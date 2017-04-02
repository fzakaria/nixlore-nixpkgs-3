From: "ben0x539" <ben0x539@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: network-manager segfaults after nixos-rebuild switch
Date: Sun, 02 Apr 2017 14:29:13 +0000
Message-ID: <24564.c290989844@nixpkgs.nixlore.dev>
In-Reply-To: <24564@nixpkgs.nixlore.dev>
References: <24564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24564#issuecomment-290989844
X-GitHub-Login: ben0x539
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifically it segfaults because `.../resolvconf -d NetworkManager` returns a non-zero exit status (saying "No resolv.conf for interface NetworkManager"); the segfault itself appears fixes in their HEAD. I haven't checked whether that makes it actually work, yet, but maybe we could arrange for it to have a resolv.conf in the meantime, whatever that means.
