From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoip-updater: new service
Date: Thu, 12 Jan 2017 16:17:22 +0000
Message-ID: <16027.c272207027@nixpkgs.nixlore.dev>
In-Reply-To: <16027@nixpkgs.nixlore.dev>
References: <16027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16027#issuecomment-272207027
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`RemainAfterExit` works really strange. On first activation `geoip-updater-setup.service` is started. On timer trigger it is stopped (because it conflicts with `geoip-updater.service`), so it will be started again on next activation. I hope this is minor issue.

Another strange consequence of setting `RandomizedDelaySec=3600` is it affects interval in a non-obvious way when you want to test this service. For example, if I set interval to `minutely`, I don't get update every minute (every random 0-3600 seconds). So automated test (which is to be written) should unset `RandomizedDelaySec` to make test not time out.
