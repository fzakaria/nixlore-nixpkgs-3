From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgbackup.jobs.* does not serialize access to the same repo
Date: Sun, 09 Dec 2018 21:20:34 +0000
Message-ID: <51778.c445572731@nixpkgs.nixlore.dev>
In-Reply-To: <51778@nixpkgs.nixlore.dev>
References: <51778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51778#issuecomment-445572731
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you elaborate on a use-case where one would one want to run different backup jobs on the same repo at the same time?

I have multiple things to back up, not all of which have the same backup schedule and not all of which are (or, in some cases, can be) mounted at the same time. I want them all backed up to the same repo so that I get deduplication between them.

> If you want to backup different directories into the same repo you could just list all directories in path. Those directories are then backed up one after another.

Then they all end up in the same archive, which means everything being backed up needs to be mounted at once, and running different backup schedules for different datasets is impossible.

> A trick to get a serial behavior could be to define the dependencies manually in your config by setting: `systemd.services.borgbackup-job-test2.after = [ "borgbackup-job-test1" ];`

I think I'd also have to give it `Type=oneshot`, since otherwise "after" will just wait for the borg process to start up, not for it to finish running. It's also not clear to me how rigorously "after" ordering dependencies are respected when multiple independent timers are going off, possibly not all at quite the same time, and some of the services being activated them have ordering dependencies between them. I'll give that a shot and see if it works, though.
