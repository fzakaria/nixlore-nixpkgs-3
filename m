From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] unpackerr: 0.16.1 -> 1.1.1, nixos/unpackerr: configure via environment variables
Date: Thu, 31 Dec 2026 13:14:58 +0000
Message-ID: <581672.c8254991709@nixpkgs.nixlore.dev>
In-Reply-To: <581672@nixpkgs.nixlore.dev>
References: <581672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581672#issuecomment-8254991709
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231131458.ZYpdyKLjZqdQPtuZB4MwQA1OXGYV2B-XFKsF035oB08@z>

> One last thing from me, should there be env var validation?

My opinion is: no. Users may set env vars that aren't in the current documentation for a variety of reasons such as patching in newer versions or for additional tools they've added.

The only caveat to this is it can be appropriate to pre-define some env vars (like already has been done with the read-only vars) to do some validation/documentation/help on specific values. I usually do this for values that almost always need to be defined (For example we could consider adding `UN_WEBSERVER_LISTEN_ADDR` with a default of `0.0.0.0:5656` (the app's default) as that's a commonly changed value (since I'm behind a reverse proxy, `127.0.0.1:5656` makes more sense for my setup.
