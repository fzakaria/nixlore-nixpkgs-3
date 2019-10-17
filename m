From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitLab backups fail
Date: Thu, 17 Oct 2019 21:42:19 +0000
Message-ID: <71124.c543373696@nixpkgs.nixlore.dev>
In-Reply-To: <71124@nixpkgs.nixlore.dev>
References: <71124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71124#issuecomment-543373696
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There seems to be both a tmpfiles rule and a gitlab `preStart` trying to empty `${cfg.statePath}/config/initializers`

As systemd-tmpfiles is run on every nixos-rebuild switch, it might clean the directory after gitlab is restarted. We should only let one thing take care of doing that - maybe the gitlab service, as it also copies in the smtp initializer.

The tmpfiles rule could be reduced to only create the directory, but not empty it.
