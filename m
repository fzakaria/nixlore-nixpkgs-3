From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [DO NOT MERGE] teamviewer service: fix PID file warning
Date: Thu, 09 Aug 2018 05:51:27 +0000
Message-ID: <44764.c411644751@nixpkgs.nixlore.dev>
In-Reply-To: <44764@nixpkgs.nixlore.dev>
References: <44764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44764#issuecomment-411644751
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not 100% sure if this would work, but: what about using `BindPaths=/run:/var/run:rbind` ([docs](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#BindPaths=)) to create a bind-mount for that specific unit file?
