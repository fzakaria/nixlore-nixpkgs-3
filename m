From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udev service: restart on rules change
Date: Wed, 03 Feb 2016 13:11:30 +0000
Message-ID: <12797.c179221659@nixpkgs.nixlore.dev>
In-Reply-To: <12797@nixpkgs.nixlore.dev>
References: <12797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12797#issuecomment-179221659
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, so we have a `reloadIfChanged` flag, but it's too broad -- we often do want to restart a service (udev, for example) when its executable is in new place, but we want to only reload if only configuration file is updated. This calls for `reloadTriggers` and more accurate fingerprints comparison in `switch-to-configuration.pl` so that we can distinguish between those two states...
