From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.{hassette,hassette-client,hassette-wire}: init at 0.70.0
Date: Tue, 01 Dec 2026 15:30:34 +0000
Message-ID: <582923.c7316033543@nixpkgs.nixlore.dev>
In-Reply-To: <582923@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923#issuecomment-7316033543
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261201153034.E2VUmY1DyIMT6T3BqDs-3bjv8Wxo9pphPruVUM6T93U@z>

Dropped the `uvicorn` bump that caused the mass rebuild: `hassette` 0.66 needs `uvicorn>=0.52.1` (a WebSocket 401 fix), so this ships 0.65.0 and the integration 0.8.0, the newest pair that works with nixpkgs' current uvicorn. The remaining commits are the three inits plus `fair-async-rlock` and the integration, so the rebuild set is back to the package itself. The uvicorn bump can go to `staging` on its own, and 0.66/0.9.0 follow once it lands.
