From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitolite: customize .gitolite.rc declaratively
Date: Wed, 13 Sep 2017 20:29:07 +0000
Message-ID: <29295.c329287505@nixpkgs.nixlore.dev>
In-Reply-To: <29295@nixpkgs.nixlore.dev>
References: <29295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29295#issuecomment-329287505
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, runCommand generates the filename [...]

Correct.

> Also, what makes it possible to create gitolite-home in your example and not care about it afterwards?

It seems gitolite just needs a place to store log files. I would be surprised if the files will be needed afterwards. I found out this by trial and error. I didn't find flag to disable logging to file.

> Is this script run in some kind of temporary directory that gets wiped once it's completed?

Correct. That directory will be created in the temporary build directory of the derivation (typically /tmp/nix-build-* something, IIRC).

> does systemd have some kind of special commands for the services to issue warnings?

You can prefix messages with a number in angle brackets, indicating severity level. ```echo "<3>this is an error message"```. Also, I think I've seen a service making "systemctl status theservice" show a dedicated "Status: <message from service>" field, but I don't know how that's implemented. I think echoing a message with severity level is fine.

> Also, users may have valid reasons not to manage .gitolite.rc via NixOS configuration. For example, they may symlink it to a file inside the gitolite-admin repository, to manage the configuration via git. gitolite documentation describes this setup, although it isn't recommended. For such users, I would add an additional option, something like manageGitoliteRc with a default of true, which would give a choice to leave the file alone and not issue warnings.

Good idea.
