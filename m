From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coturn: init at 4.5.0.3
Date: Fri, 17 Jun 2016 12:30:21 +0000
Message-ID: <16284.c226756618@nixpkgs.nixlore.dev>
In-Reply-To: <16284@nixpkgs.nixlore.dev>
References: <16284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16284#issuecomment-226756618
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a short look at the docs it should be possible to start `turnserver` as user instead of root. So it may be worth setting `User` and `Group` in the service config and not rely on privilege dropping.
Note that the change to the pidfile is required for this to work since the turn user has no permission to write to `/run/` directly.
