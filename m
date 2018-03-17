From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Sat, 17 Mar 2018 15:43:21 +0000
Message-ID: <36927.c373929779@nixpkgs.nixlore.dev>
In-Reply-To: <36927@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#issuecomment-373929779
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about a `printStats` option that does `borg info $lastArchive`?

If we substitute the date using `archiveDateFormat`, the user might still use placeholders like `{hostname}` in their `archiveBaseName` (e.g. because that's what they always did in their cron job) and then, `borg rename` will fail because we assume the archive name doesn't change. Of course, we can tell people not to use placeholders but who reads through all option descriptions anyway?
Also, I don't think that doing `borg info $lastArchive` is a very big overhead.

I already removed `--stats` from the `extraCreateArgs` example.
