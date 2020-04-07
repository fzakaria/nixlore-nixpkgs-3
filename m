From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-containers: fix atomic restart
Date: Tue, 07 Apr 2020 14:07:40 +0000
Message-ID: <80169.c610408171@nixpkgs.nixlore.dev>
In-Reply-To: <80169@nixpkgs.nixlore.dev>
References: <80169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80169#issuecomment-610408171
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm okay with this approach for now if we are adamant on getting it out for 20.03  

If not, I would like to wait until we complete the 245 release, and see if the issues I encountered in the linked systemd issue goes away.  If we keep using `--keep-unit` with the inclusion of `--kill-signal=SIGTRM3` then `systemctl stop container@foo` should be sufficient to kill the container, without the `machinectl terminate` call
