From: "unjordy" <unjordy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netatalk: 3.1.0 -> 3.1.7 with ehmry's service module and bug fixes
Date: Wed, 06 Jan 2016 18:08:58 +0000
Message-ID: <9245.c169406979@nixpkgs.nixlore.dev>
In-Reply-To: <9245@nixpkgs.nixlore.dev>
References: <9245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9245#issuecomment-169406979
X-GitHub-Login: unjordy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for cleaning this up and committing it! Work never did quite let up once deadlines got closer. I do want to ask for the future though: aren't services meant to open their own ports on the firewall once that service is enabled? For example, once you enable SSH it opens TCP port 22 on the firewall without any need for the administrator to change another part of their system configuration. I was actually very surprised when I first noticed netatalk didn't do this on its own, and once I realized what was going on it took a trip to Google to figure out which ports I needed to open. What's the recommended style for future service declarations: opening ports for servers, or leaving it to the admin?
