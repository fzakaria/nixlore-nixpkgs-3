From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cjdns: Improving systemd unit description
Date: Sat, 05 Nov 2016 14:33:02 +0000
Message-ID: <20177.c258615354@nixpkgs.nixlore.dev>
In-Reply-To: <20177@nixpkgs.nixlore.dev>
References: <20177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20177#issuecomment-258615354
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because it requires networking to be up before it can create a connection. If you have a slow-starting network connection, then cjdns will fail if it's started too soon after starting networking.

If networking goes down, then having cjdns running is pointless; I'm also not sure if it can even re-establish a connection after losing the network yet.

It's also a security thing - if networking goes down and cjdns doesn't properly reauthenticate peers when it's re-established, an attacker could perform a MITM.
