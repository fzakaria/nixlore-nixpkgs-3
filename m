From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make journald restart unconditionally when it crashes
Date: Sat, 02 Nov 2019 01:21:09 +0000
Message-ID: <72510.c548996834@nixpkgs.nixlore.dev>
In-Reply-To: <72510@nixpkgs.nixlore.dev>
References: <72510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72510#issuecomment-548996834
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I propose that we fix it in NixOS by adding to the default config:

```nix
# ensure Restart=always is always honoured
systemd.services.systemd-journald.unitConfig.StartLimitIntervalSec = 0;
```
