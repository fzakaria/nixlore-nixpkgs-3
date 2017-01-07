From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoip-updater: new service
Date: Sat, 07 Jan 2017 12:51:53 +0000
Message-ID: <16027.c271082073@nixpkgs.nixlore.dev>
In-Reply-To: <16027@nixpkgs.nixlore.dev>
References: <16027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16027#issuecomment-271082073
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, looks like I introduced a regression when adding syslog priority levels with "logger". systemd doesn't understand which unit the messages come from. So "systemctl status geoip-updater" doesn't show any messages. But the journal contains all messages (with proper error levels).

I'll see if I can make it work with "logger", or else find another solution. I really want to have "journalctl -b -perr".
