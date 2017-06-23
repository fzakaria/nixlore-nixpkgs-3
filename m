From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network interfaces: restore bridge slaves
Date: Fri, 23 Jun 2017 17:30:48 +0000
Message-ID: <26765.c310726630@nixpkgs.nixlore.dev>
In-Reply-To: <26765@nixpkgs.nixlore.dev>
References: <26765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26765#issuecomment-310726630
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz @mxxz I wonder if this is the right solution.

We try to prevent the bridge from restarting by actually defining a reload. But when the restart can not be prevented, then yes, loosing all slaves that are not part of the bridge definition is part of the deal and imho expected behaviour.

I think the correct solution is to define require- and after-dependencies from the services that place additional slaves into bridge onto the bridge service itself.

So if the problem here is that containers loose their connectivity when the bridge is restarted, at first we should try to prevent the bridge from restarting and then we should make the container depend on the bridge service and therefor stop the container before the bridge is restarted and start the container again after the bridge is restarted.
