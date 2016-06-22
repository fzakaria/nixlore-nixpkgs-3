From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add a module for Emacs daemon
Date: Wed, 22 Jun 2016 12:50:10 +0000
Message-ID: <16356.c227732690@nixpkgs.nixlore.dev>
In-Reply-To: <16356@nixpkgs.nixlore.dev>
References: <16356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16356#issuecomment-227732690
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I recommend changing the `$machine->sleep(1)` into `$machine->waitUntilSucceeds("systemctl --user daemon-reload");`. This would effectively wait for the user service manager to be started.

I'm not really sure about how is the best way to enable a systemd user service in NixOS. Because configuring `systemd.user.services.emacs.wantedBy = [ "default.target" ];` will cause an emacs daemon to be started for any user who logs in (e.g. root as well). There needs to be a symlink in `~/.config/systemd/user` so that it automatically starts emacs daemon. But maybe do delete the text about `systemctl --user enable emacs` because the warning message from systemctl is quite confusing.

It looks merge-worthy to me, but I'm not highly experienced with NixOS.
