From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling persistent user instance systemd
Date: Tue, 10 Oct 2023 02:11:18 +0000
Message-ID: <3702.c1754209474@nixpkgs.nixlore.dev>
In-Reply-To: <3702@nixpkgs.nixlore.dev>
References: <3702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3702#issuecomment-1754209474
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like @michalrus subsequently stopped using his module and deleted it. I updated it slightly to work with recent NixOS: https://gist.github.com/graham33/fdbdcc18317a621d9dd54beb36be6683
> 
> I agree with @busti that this seems like it's good enough to just add as a regular user option. Happy to make a PR if that helps?

~~I tried tidying this up and making it PR-able, but when testing it locally, the `loginctl enable-linger` commands fail with `read-only file system`. Looking at `strace` on logind, it's getting EROFS when it tries to modify the contents of `/var/lib/systemd/linger`.~~

~~Looking at the unit file for `systemd-logind.service`, it doesn't have that directory listed under `ReadWritePaths`, but it does have it listed as the `StateDirectory`, so I would expect it to be mounted writeable regardless.~~

~~I can rework the PR to instead just `touch` or `unlink` the linger files, but (a) that's less clean and (b) I'm not sure if `logind` does more than just manipulating those files (e.g. maybe it pokes `systemd` to tell it to start/stop the user slice as well or someting).~~

~~How did you work around this?~~

I tested on two other nixos machines and it worked fine there, and looking at /proc/logind/mounts it looks like the logind on the first system I tested on was using an old configuration for some reason. `systemctl restart systemd-logind` put everything in order and I'll try to get the PR up later today. Sorry for the red herring.
