From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added boot.initrd.logCommands and boot.logCommands in order to log the command output from early userspace in stage-1 and stage-2
Date: Mon, 22 Feb 2016 05:54:20 +0000
Message-ID: <13119.c187024591@nixpkgs.nixlore.dev>
In-Reply-To: <13119@nixpkgs.nixlore.dev>
References: <13119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13119#issuecomment-187024591
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can view logs in general using:

```
sudo journalctl SYSLOG_IDENTIFIER=stage-1-init
sudo journalctl SYSLOG_IDENTIFIER=stage-2-init
```

Or

```
sudo journalctl --identifier=stage-1-init
sudo journalctl --identifier=stage-2-init
sudo journalctl -t stage-1-init
sudo journalctl -t stage-2-init
```
