From: "leotaku" <leotaku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: allow `iwd` as Wi-Fi backend
Date: Mon, 25 Feb 2019 19:25:44 +0000
Message-ID: <51803.c467147280@nixpkgs.nixlore.dev>
In-Reply-To: <51803@nixpkgs.nixlore.dev>
References: <51803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51803#issuecomment-467147280
X-GitHub-Login: leotaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr I have been using this PR on a nixos-unstable-based system for the last 2 days and have found some problems with it:

1. Networkmanager fails to scan for/connect to any acess points after boot. Restarting the network-manager.service immediately fixes this problem.
2. Networkmanager starts the iwd.service itself via dbus, however its full name is "net.connman.iwd"
3. Putting my laptop/machine to sleep causes the network-manager.services to spit out various errors. Reconnecting to any network after wake then also takes much longer than just using iwd without networkmanager.

(1.) should probably be fixably with some systemd trickery
(2.) might not actually be a problem (I just found it strange that networkmanager would start a service with "connman" in its name as they seem to be completly different projects)
(3.) is likely an issue with networkmanagers iwd integration itself, but maybe it is related to how the module configures/starts the service

Please query me for any additional logs/settings/etc. I'd be happy to help.
