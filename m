From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Restarting socket units
Date: Fri, 22 Oct 2021 09:06:56 +0000
Message-ID: <73853.c949430912@nixpkgs.nixlore.dev>
In-Reply-To: <73853@nixpkgs.nixlore.dev>
References: <73853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73853#issuecomment-949430912
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that I have a proper keyboard, it's roughly:
- Changing the socket restarts it
- Changing the socket while the service is active restarts it and stops the service
- Changing the service does nothing when the service is not active
- Changing the service while it is active stops it but leaves the socket untouched
- Changing both while the service is active stops the service and restarts the socket

This may not work because there is a race in systemd that we cannot fix but we output a message if that happens.
The race happens when the service should be stopped and the socket should be restarted. If the service gets re-activated between these two steps, restarting the socket fails.
