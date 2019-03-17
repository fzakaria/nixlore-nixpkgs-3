From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nginx: expose generated config and allow nginx reloads
Date: Sun, 17 Mar 2019 22:55:05 +0000
Message-ID: <57429.c473723777@nixpkgs.nixlore.dev>
In-Reply-To: <57429@nixpkgs.nixlore.dev>
References: <57429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57429#issuecomment-473723777
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW it is not exposed in `nix repl`, `configFile` is a private let-binding when making virtual hosts via module system. And `systemctl show` isn't very fun for debugging...

But I agree this should be default! I just don't want to push this until there is some decision over https://github.com/NixOS/nixpkgs/pull/24476. I can rename option to `enableReload` if this will be chosen as a way to go.

cc @fpletz @Infinisil @fadenb @bobvanderlinden
