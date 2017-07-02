From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ucspi-tcp broken
Date: Sun, 02 Jul 2017 20:15:00 +0000
Message-ID: <27063.c312514383@nixpkgs.nixlore.dev>
In-Reply-To: <27063@nixpkgs.nixlore.dev>
References: <27063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27063#issuecomment-312514383
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure is due to `s{u,g}id` bits now being illegal. To fix it, patch the `ucspi-tcp` build recipe to avoid attempting to create files with those bits set.
