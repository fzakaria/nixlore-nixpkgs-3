From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: power management is not loaded in plasma 5
Date: Thu, 13 Jul 2017 11:55:42 +0000
Message-ID: <24563.c315056605@nixpkgs.nixlore.dev>
In-Reply-To: <24563@nixpkgs.nixlore.dev>
References: <24563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24563#issuecomment-315056605
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

One way to mitigate this temporarily would be to disable session saving. In `System Settings > Startup and Shutdown > Desktop Session` choose `Start with an empty session` under `On Login`.

It seems that most of the saved programs have paths in `/run/current-system/sw/` which is good. The only offenders seem to be `powerdevil` and `kdeconnect`. I wonder if this is due to their being started by D-Bus. Their service files may need to be changed; I will investigate that.
