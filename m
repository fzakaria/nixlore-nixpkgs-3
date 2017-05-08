From: "antonxy" <antonxy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightworks: init at 14.0.0
Date: Mon, 08 May 2017 21:10:52 +0000
Message-ID: <25552.c299992036@nixpkgs.nixlore.dev>
In-Reply-To: <25552@nixpkgs.nixlore.dev>
References: <25552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25552#issuecomment-299992036
X-GitHub-Login: antonxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I updated that.
The `--set-rpath` option did not seem to work, the program did not find the libraries in the `$out/lib/lightworks` folder.
But I noticed that the `spawn` binary is not used anyway, so I removed it (it spawns `ntcardvt` and displays a loading bar, but the `lightworks` script in `bin` calls `ntcardvt` directly).
