From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex: rewrite to use FHS userenv
Date: Fri, 15 Mar 2019 21:47:38 +0000
Message-ID: <56565.r215261954@nixpkgs.nixlore.dev>
In-Reply-To: <56565@nixpkgs.nixlore.dev>
References: <56565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56565#pullrequestreview-215261954
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I tried to run this against the current [`nixos-unstable-small` (eb2a26f5c61)](https://github.com/NixOS/nixpkgs/commit/eb2a26f5c61) channel.

The service won't start:

```
Mar 15 22:39:37 odin systemd[1]: Started Plex Media Server.
Mar 15 22:39:37 odin plexmediaserver[29398]: /nix/store/cinw572b38aln37glr0zb8lxwrgaffl4-bash-4.4-p23/bin/bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
Mar 15 22:39:37 odin plexmediaserver[29398]: terminate called after throwing an instance of 'std::runtime_error'
Mar 15 22:39:37 odin plexmediaserver[29398]:   what():  locale::facet::_S_create_c_locale name not valid
Mar 15 22:39:37 odin systemd[1]: plex.service: Main process exited, code=killed, status=6/ABRT
Mar 15 22:39:37 odin systemd[1]: plex.service: Failed with result 'signal'.
Mar 15 22:39:38 odin systemd[1]: plex.service: Service RestartSec=100ms expired, scheduling restart.
Mar 15 22:39:38 odin systemd[1]: plex.service: Scheduled restart job, restart counter is at 5.
Mar 15 22:39:38 odin systemd[1]: Stopped Plex Media Server.
```

I'm not sure this is related to this PR as I got a similar issue with `LOCALE` while using python 3 in a FHSEnv. https://github.com/NixOS/nixpkgs/issues/56347 might be related.
