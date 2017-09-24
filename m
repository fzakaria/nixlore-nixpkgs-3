From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.mysqlBackup: Backup job might break due to garbage collection
Date: Sun, 24 Sep 2017 19:47:16 +0000
Message-ID: <29031.c331734676@nixpkgs.nixlore.dev>
In-Reply-To: <29031@nixpkgs.nixlore.dev>
References: <29031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29031#issuecomment-331734676
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fadenb what's your plan on posing a PR for the systemd-timer change? Is there something you still want to change? I think it turned out well, my only remark would be that I'd personally have set `AccuracySec = "5m";` to something larger like 1h, to follow the `systemd.timer` man page “To optimize power consumption, make sure to set this value as high as possible and as low as necessary.” - but I guess how much Accuracy is necessary differs between use cases. 🙃

Together with https://github.com/NixOS/nixpkgs/pull/29703 we could get this fixed finally. 👍
