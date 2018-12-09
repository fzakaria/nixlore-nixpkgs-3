From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgbackup.jobs.* does not serialize access to the same repo
Date: Sun, 09 Dec 2018 15:00:15 +0000
Message-ID: <51778.c445544701@nixpkgs.nixlore.dev>
In-Reply-To: <51778@nixpkgs.nixlore.dev>
References: <51778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51778#issuecomment-445544701
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you elaborate on a use-case where one would one want to run different backup jobs on the same repo at the same time?  If you want to backup different directories into the same repo you could just  list all directories in `path`. Those directories are then backed up one after another. 

A trick to get a serial behavior could be to define the dependencies manually in your config by setting: `systemd.services.borgbackup-job-test2.after = [ "borgbackup-job-test1" ];`
