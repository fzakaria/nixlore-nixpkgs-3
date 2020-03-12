From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-synapse: 1.9.1 -> 1.11.1
Date: Thu, 12 Mar 2020 21:01:09 +0000
Message-ID: <80447.c598416365@nixpkgs.nixlore.dev>
In-Reply-To: <80447@nixpkgs.nixlore.dev>
References: <80447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80447#issuecomment-598416365
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just discussed the issue with @fpletz today. We decided that the best solution for now is to remove the database handling entirely (as it's implemented in several other modules). The change will be documented and users can copy configurations from the VM test or the docs for a database setup.

New users will have to take care of their database on their own, users with existing setups won't have any issues as the database is configured already.

If you deploy an existing configuration to a new machine, the missing database-setup will be detected by an assertion which instructs the user to either configure the database manually or to provide a database on a foreign host.

The change is currently work in progress :)
