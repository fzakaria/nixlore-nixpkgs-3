From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Platformio: 3.5.2 -> 3.5.3 and fix for click dependency
Date: Tue, 19 Jun 2018 20:17:42 +0000
Message-ID: <42254.c398531125@nixpkgs.nixlore.dev>
In-Reply-To: <42254@nixpkgs.nixlore.dev>
References: <42254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42254#issuecomment-398531125
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`click-5` doesn't try to execute the `locale` binary (and `platformio-core` itself requires `click>=5,<6`, so no way to use `click-6`). As `platformio` seems to be the only package overriding `click`, LGMT simply dropping that patch in the override.
