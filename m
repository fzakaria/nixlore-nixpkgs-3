From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/documentation: add option to generate caches
Date: Mon, 04 May 2020 07:37:35 +0000
Message-ID: <86489.c623306806@nixpkgs.nixlore.dev>
In-Reply-To: <86489@nixpkgs.nixlore.dev>
References: <86489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86489#issuecomment-623306806
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some notes:

- I tried to avoid using `symlinkJoin` by dumping all the paths in a `man.conf` inside the `runCommandLocal` and calling `mandb -C man.con`. However it kept overwriting the index for each path so that the index only contained the pages of the very last package.

- Maybe the patch should use a custom name instead of `man_db.conf` if we want to avoid indexing non-Nix packages on the system. I'm not sure whether this is expected or advisable.
