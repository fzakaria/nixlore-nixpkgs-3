From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.timezone: set TZ to :/etc/localtime
Date: Tue, 02 Jun 2020 10:13:34 +0000
Message-ID: <23078.c637439716@nixpkgs.nixlore.dev>
In-Reply-To: <23078@nixpkgs.nixlore.dev>
References: <23078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23078#issuecomment-637439716
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I must have force-pushed my git branch by mistake and undid @samueldr's merge conflict fixes...

Note that while I was using these changes, I was running into a bug where Go programs couldn't parse the `TZ=:/etc/localtime` environment variable correctly and defaulted to the UTC timezone.

Perhaps golang/go#27570 would fix that (but I'm not sure).
