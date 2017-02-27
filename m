From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Start new systemd services explicitly?
Date: Mon, 27 Feb 2017 10:51:37 +0000
Message-ID: <23221.c282688189@nixpkgs.nixlore.dev>
In-Reply-To: <23221@nixpkgs.nixlore.dev>
References: <23221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23221#issuecomment-282688189
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I don't understand the problem correctly, but if the issue is that the reconfiguration service runs before `multi-user.target` has been reached, isn't the solution to order it after `multi-user.target` (or `default.target`)? We probably don't want to reconfigure the system while it's still booting...

BTW, it might be interesting to look into `system-update.target` (see systemd.special(7)), which can be used to boot into an alternative (i.e. much smaller) configuration to run an update process. For example, the EC2 initrd could create `/system-update` if it sees the appropriate instance user data, to trigger the reconfiguration script in a restricted environment (i.e. with only limited networking and no other services).
