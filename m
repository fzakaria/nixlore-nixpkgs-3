From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system: socket unit restart logic
Date: Thu, 09 Apr 2020 13:21:26 +0000
Message-ID: <33661.c611524534@nixpkgs.nixlore.dev>
In-Reply-To: <33661@nixpkgs.nixlore.dev>
References: <33661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33661#issuecomment-611524534
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OH yeh i'm misreading the original PR sorry.

However I still think it doesn't work in all scenarios. Some services that are socket-activated are themselves still added to `multi-user.target`.  This way the socket activaiton logic is only used to enable parallel start up, but not on-demand startup.  This is a valid usecase that some of the sockets that systemd itself ships utilize. So we shouldn't always `stop` the service when the `socket` is restarted

This is also explained in this blog: http://0pointer.de/blog/projects/socket-activation.html
