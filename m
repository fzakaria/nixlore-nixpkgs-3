From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: 8.0.6 -> 8.1.1
Date: Thu, 31 Oct 2019 23:14:09 +0000
Message-ID: <71365.c548605165@nixpkgs.nixlore.dev>
In-Reply-To: <71365@nixpkgs.nixlore.dev>
References: <71365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71365#issuecomment-548605165
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be related, I think it's the same problem or at least this change the reason. I have had a lot of problems lately with WiFi on nixos-unstable (and/or 19.09) and some (possibly the only problem was dhcpcd, but I think I had multiple issues and it was only one) of them were definitely related to dhcpcd. The logs I have are quite similar to the ones above. I've been watching on IRC and know of probably something like 6 or more people that have only recently had problems. In most of the cases disabling with `networking.dhcpcd.enable = false;` was enough. I don't know that all of us use network manager but it seems more likely correlated than not. I saw at least one person that was using iwd with dhcpcd related problems, too.

I don't know if that's helpful but maybe it will help someone figure out what's going wrong. Or at least see how to disable it if  they somehow end up getting it before the revert goes through or w/e. I can provide additional log files by request if that would be of use.
