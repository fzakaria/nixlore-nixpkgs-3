From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: share accounts between certificates
Date: Mon, 13 Apr 2020 23:25:41 +0000
Message-ID: <85185.c613145179@nixpkgs.nixlore.dev>
In-Reply-To: <85185@nixpkgs.nixlore.dev>
References: <85185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85185#issuecomment-613145179
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am tempted to check if `/var/lib/acme/.lego/${cert}` is a directory and remove it, thus undoing the effect of #85152

Guessing you mean `/var/lib/acme/.lego/${cert}/accounts`? I think it's a bad idea to delete people's account private keys without their consent; they're not terribly valuable, but they do matter for revocations, and CAA records can tie certificate issuance to account IDs, so although the window of opportunity here was small, we should probably support users who already got migrated to one account per certificate.

@GrahamcOfBorg test acme
