From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cjdns: Improving systemd unit description
Date: Tue, 08 Nov 2016 01:37:07 +0000
Message-ID: <20177.c259019552@nixpkgs.nixlore.dev>
In-Reply-To: <20177@nixpkgs.nixlore.dev>
References: <20177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20177#issuecomment-259019552
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> networking.target gives no guarantee that networking is up. You might want to depend on network-online.target

Yeah, I changed it to that. It still seems to have issues. Apparently network-online.target comes up before the connection is properly established (for my hardware), so the service tries rebooting (too quickly) and hits the start up rate limit. But due to having a "Restart=" option set, combined with rate limiting being different from the default, it doesn't attempt any further restarts. 

Then the same thing happens with the cjdns-resume.service. I can't figure this out - I don't understand why rate limiting combined with restart means don't restart after being rate limited!
