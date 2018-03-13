From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: init
Date: Tue, 13 Mar 2018 21:02:32 +0000
Message-ID: <36927.c372817264@nixpkgs.nixlore.dev>
In-Reply-To: <36927@nixpkgs.nixlore.dev>
References: <36927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36927#issuecomment-372817264
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good stuff!

A couple of things I would like to see in this PR, which you can pull from my module if you like:

1. Guarantee that postHook is invoked before exit, even if there is an error during backup. I use pre/postHook for mount and/or LVM snapshotting, and I need to have a way to clean up afterwards.

2. Have an option for which directory "borg create" is invoked from. This is needed for backing up LVM snapshots without messing up file paths in the backup. (This is "rootDir" in my module.)

3. Add "UNSUCCESSFUL" or something to archive names in case of error. I like to run "borg list" and know right there whether I'm looking at good or bad backups. (In my module I name archives "${archivename}.UNSUCCESSFUL" and remove the "UNSUCCESSFUL" part only on success.)
