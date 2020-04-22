From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: Not creating stateDir on nginx systemd service unit restart
Date: Wed, 22 Apr 2020 22:51:35 +0000
Message-ID: <85752.c618080240@nixpkgs.nixlore.dev>
In-Reply-To: <85752@nixpkgs.nixlore.dev>
References: <85752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85752#issuecomment-618080240
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the long-term goal here is to move things towards `StateDirectory`, `RuntimeDirectory`, and the systemd journal /`LogsDirectory` - as systemd would take care of creating all these folders with the right permissons, but that's a bit more work.
