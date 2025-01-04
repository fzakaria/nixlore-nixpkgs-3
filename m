From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starting postgresql demands that `/run/postgresql` exists
Date: Sat, 04 Jan 2025 10:03:07 +0000
Message-ID: <83770.c2571086854@nixpkgs.nixlore.dev>
In-Reply-To: <83770@nixpkgs.nixlore.dev>
References: <83770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83770#issuecomment-2571086854
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that I don't consider this issue to be a bug, since setting the socket directory outside of /tmp does prevent server spoofing, as mentioned earlier.

Changing the default behavior to make postgresql doesn't work out of box is not a feature, no matter how many distros do this.

> Even if we would set the socket directory to /tmp, the Unix socket files would conflict with an existing PostgreSQL instance. The application in question really should use a dedicated directory for the socket path, use an abstract socket or no Unix domain socket at all to prevent conflicts.

The socket file is named with the server's port number in it.
