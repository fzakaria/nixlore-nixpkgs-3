From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Declarative nginx module with ACME support
Date: Wed, 01 Jun 2016 20:01:34 +0000
Message-ID: <15862.c223107566@nixpkgs.nixlore.dev>
In-Reply-To: <15862@nixpkgs.nixlore.dev>
References: <15862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15862#issuecomment-223107566
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trishume Ah, that would be nice as well. But it'll still trigger errors when such options are enabled. This PR in itself has the potential to cause configuration errors when using an existing `configuration.nix`. What aches me a bit is that Nginx is restarted on configuration changes instead of reloaded. There are probably good reasons for restarting, but it'll cause nginx to fully stop working when the Nginx configuration as a whole is incorrect. Since this PR has the potential to do this, I made #15906 to address this issue.
