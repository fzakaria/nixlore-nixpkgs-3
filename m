From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: Sandbox the service using systemd
Date: Fri, 03 May 2019 23:53:33 +0000
Message-ID: <60646.r233700876@nixpkgs.nixlore.dev>
In-Reply-To: <60646@nixpkgs.nixlore.dev>
References: <60646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60646#pullrequestreview-233700876
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I like using systemd sandboxing options and also not running nginx as root, but I think some of these changes will cause too much breakage. In particular, there are lots of reasons that nginx needs read and write access to arbitrary parts of the filesystem. Just looking through my configuration, I identified a couple of things that will break with no satisfactory workaround that I can see.

Also, these restrictions risk confusing users as they have to use nginx differently than they are used to on other operating systems.

Note that I have not actually tested this PR on any of my systems, so I could be wrong about some of the breakages.
