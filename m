From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restya-board: Restya board config fix
Date: Thu, 05 Dec 2019 12:06:36 +0000
Message-ID: <74763.c562101776@nixpkgs.nixlore.dev>
In-Reply-To: <74763@nixpkgs.nixlore.dev>
References: <74763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74763#issuecomment-562101776
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is unfortunate. In that case I worry this might be a bit too fragile to allow NixOS to run the migrations for the user... If some user skips a NixOS version and we bump `previousVersion` the user would be in trouble. If the user installs a custom version they would be in trouble. Other unforeseen issues, potentially.

Maybe best to add a note to the documentation? What does `restya-board` do if you access the application without having run the most recent migration(s)?

Given the problems associated with running database migrations in the module I'd ask that @uvNikita, @c0bw3b, and @ryantm reconsider the conclusion of requiring NixOS to run database migrations agreed upon in https://github.com/NixOS/nixpkgs/pull/49618 and potentially provide some feedback on this PR.
