From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/loolwsd: init - LibreOffice/Collabora Online
Date: Wed, 30 Dec 2020 16:41:06 +0000
Message-ID: <77383.c752685090@nixpkgs.nixlore.dev>
In-Reply-To: <77383@nixpkgs.nixlore.dev>
References: <77383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77383#issuecomment-752685090
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and updated to `7.0.1.1`.

Changes:
- dropped nextcloud test as it requires internet connection for plugin download, will replace it with simple one testing that `loolwsd` responds to queries
- increased `systemplate` startup timeout
- switched proxy urls to `::1`
- squashed into 4 commits

Running this in a VM, needs bit more testing and polish but it looks good so far.

Edit 2021-01-07: added `cap_chroot` required by `7.0`+ (quote from IRC: "mmeeks: should make performance in the can't-bind-mount case very much faster")

What remains is example config and smoke test (at least `curl -v http://[::1]:9980/hosting/discovery`)
