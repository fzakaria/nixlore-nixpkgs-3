From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: home parameter breaks nextcloud
Date: Thu, 09 Apr 2020 14:31:17 +0000
Message-ID: <81623.c611560053@nixpkgs.nixlore.dev>
In-Reply-To: <81623@nixpkgs.nixlore.dev>
References: <81623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81623#issuecomment-611560053
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just took a brief look at this. This seems to happen since the `phpfpm-nextcloud.service` unit has the setting `ProtectHome` set to `true`. To quote `systemd.exec(5)`:

```
       ProtectHome=
           Takes a boolean argument or the special values "read-only" or "tmpfs". If true, the directories /home, /root, and /run/user are made inaccessible and empty for processes invoked by this unit. If
           set to "read-only", the three directories are made read-only instead. If set to "tmpfs", temporary file systems are mounted on the three directories in read-only mode. The value "tmpfs" is useful
           to hide home directories not relevant to the processes invoked by the unit, while still allowing necessary directories to be made visible when listed in BindPaths= or BindReadOnlyPaths=.
```

Due to this, PHPFpm can't read the config file in `/home/nextcloud/config` and Nextcloud sets the log dir to the nginx-root (which is a store-path) and fails after that.
