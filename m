From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UIDs are not assigned for all service module users
Date: Wed, 31 Jul 2019 21:28:38 +0000
Message-ID: <60732.c517028333@nixpkgs.nixlore.dev>
In-Reply-To: <60732@nixpkgs.nixlore.dev>
References: <60732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60732#issuecomment-517028333
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something I just noticed: Due to dynamically allocated uids/gids persisting, even when the corresponding service is disabled again, the limit won't be 500 services *enabled* at a time, but 500 services *ever used*.

While it would be really hard to trigger this limit, the number of services ever used *does* continually increase over the lifetime of a NixOS system.

Because this is really hard to do (hell, we don't even have that many services in NixOS), I think it's safe to ignore.
