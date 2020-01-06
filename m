From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samurai: init at 1.0
Date: Mon, 06 Jan 2020 22:01:27 +0000
Message-ID: <77140.c571334359@nixpkgs.nixlore.dev>
In-Reply-To: <77140@nixpkgs.nixlore.dev>
References: <77140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77140#issuecomment-571334359
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notes in case folks are interested/find it useful:

---------------

Possible issues preventing replacing ninja w/samu (regardless of whether that's desired, not here to tackle that):
* Our ninja setup-hook tries to use to `query` tool which samurai doesn't currently support, as part of detecting if 'test' is a valid target.
* meson tries to use `compdb` tool, which samu(rai) doesn't support and seems unlikely it will in the near future (see https://github.com/michaelforney/samurai/issues/19 and https://github.com/michaelforney/samurai/issues/25 ).

When used with meson, may want to disable terminal escapes (color diagnostics), see README.
