From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rsnapshot module: Pidfile in /run/rsnapshot/
Date: Thu, 12 Feb 2015 18:14:45 +0000
Message-ID: <6302.c74121860@nixpkgs.nixlore.dev>
In-Reply-To: <6302@nixpkgs.nixlore.dev>
References: <6302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6302#issuecomment-74121860
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer the rsnapshot module does not define a systemd service, its a system cron job. The preStart script will never run. It looks to me like rsnapshot will be executed as root via cron and that patching is unnecessary. I wonder, did the original error occur when you invoked rsnapshot directly?
