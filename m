From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/icingaweb2: Fix php extensions package
Date: Sat, 09 May 2020 11:00:58 +0000
Message-ID: <86945.r408640522@nixpkgs.nixlore.dev>
In-Reply-To: <86945@nixpkgs.nixlore.dev>
References: <86945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86945#pullrequestreview-408640522
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that we now have functions to build a PHP with extensions - `php.withExtensions` or `php.buildEnv`. They're documented in `doc/languages-frameworks/php.section.md` if you want to know more. It's not strictly necessary to use them, of course - with the current functionality in the module, it shouldn't really matter; it mostly matters if you want to implement a way for people to specify the PHP package in use.

If you want to go with the current solution, I would recommend using `php.extensions` instead of `phpExtensions`, though. `phpExtensions` should probably be removed anyways to lessen confusion.
