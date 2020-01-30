From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fail2ban module configuration: Fatal: can't open lock file /run/xtables.lock: Read-only file system
Date: Thu, 30 Jan 2020 18:52:39 +0000
Message-ID: <41422.c580399861@nixpkgs.nixlore.dev>
In-Reply-To: <41422@nixpkgs.nixlore.dev>
References: <41422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41422#issuecomment-580399861
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I would be able to do that, but I'd need some input on how to solve it:

 - Just add an assertion that `services.fail2ban.enable == networking.firewall.enable`
 - Remove the default jails, as it is possible to use `fail2ban` without `iptables` (e.g. to send mails  or run custom commands)

I prefer the first approach, as the available actions/filters [are hardcoded](https://github.com/NixOS/nixpkgs/blob/5e46d5a7b59d69e7b86239195f58d26277ae0370/nixos/modules/services/security/fail2ban.nix#L94) and this is probably the easiest solution.

But as it might be useful to lift that restriction (so that it's possible  to add custom filters [like a whitelisting approach](https://linux.spiney.org/putting_fail2ban_good_use)), the second approach might be more useful (although adding custom filters is probably used only occasionally).
