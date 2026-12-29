From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: handle empty /etc/machine-id
Date: Tue, 29 Dec 2026 12:40:09 +0000
Message-ID: <605193.c8185777683@nixpkgs.nixlore.dev>
In-Reply-To: <605193@nixpkgs.nixlore.dev>
References: <605193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605193#issuecomment-8185777683
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229124009.mESb1FtslgHqiwPnCRTR_YWhW1ENm3b9WpDDWTw-OIM@z>

Thank you, fix looks good but I think it doesn't fix the underlying issue completely. `nixos-install` with an immutable /etc still fails: without a machine ID, bootctl install tries to write /etc/kernel/entry-token and hits the read-only /etc.
