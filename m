From: "bchallenor" <bchallenor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vpnc does not work with systemd-resolved
Date: Fri, 31 Jan 2020 22:38:01 +0000
Message-ID: <54620.c580941858@nixpkgs.nixlore.dev>
In-Reply-To: <54620@nixpkgs.nixlore.dev>
References: <54620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54620#issuecomment-580941858
X-GitHub-Login: bchallenor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally the vpnc package wouldn't hardcode a dependency on openresolv, but now that #54617 is fixed, `vpnc.override { openresolv = systemd; }` is a viable workaround.
