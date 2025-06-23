From: "waltmck" <waltmck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative printer configuration fails if printer unavailable
Date: Mon, 23 Jun 2025 20:57:38 +0000
Message-ID: <78535.c2997922037@nixpkgs.nixlore.dev>
In-Reply-To: <78535@nixpkgs.nixlore.dev>
References: <78535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78535#issuecomment-2997922037
X-GitHub-Login: waltmck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I frequently do reboots when I am not on the same local network as my printer, but I still want to declaratively manage it by IP address so that it works without avahi when I am on the same LAN. Using `ensure-printers` works but it means that my `systemd` status is constantly `degraded`.

If @aanderse is correct that this is indeed desired behavior, I think that there should be an alternative way of declaratively managing printers that can handle intermittent printer unavailability more gracefully.
