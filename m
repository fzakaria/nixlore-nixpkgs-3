From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: supplicant service fails to start on resume from suspend
Date: Mon, 09 Jul 2018 13:59:28 +0000
Message-ID: <19029.c403489013@nixpkgs.nixlore.dev>
In-Reply-To: <19029@nixpkgs.nixlore.dev>
References: <19029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19029#issuecomment-403489013
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, I can confirm @Profpatsch's observation here (without the patch). `journalctl` shows that dhcpcd is informed (a `kill -HUP` is happening), but supplicant is not restarted.
