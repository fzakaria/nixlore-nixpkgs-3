From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-journal-gatewayd: add systemd-journal group
Date: Sun, 28 Dec 2014 22:23:34 +0000
Message-ID: <5486.c68221668@nixpkgs.nixlore.dev>
In-Reply-To: <5486@nixpkgs.nixlore.dev>
References: <5486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5486#issuecomment-68221668
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the `z /var/log/journal/%m/* 0640 root systemd-journal - -` line is necessary, because with setgid bit on the /var/log/journal/%m directory, the files created there should get correct permissions automatically. It will not fixup already created files though, so I see that point, but I think we should deviate as little as possible from upstream.

I'll leave it up to people with more knowledge about systemd (and systemd + NixOS) to decide whether the current patch is OK or if we should use (more of) the tmpfiles.d thingy directly.
