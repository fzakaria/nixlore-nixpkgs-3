From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: taskwarrior fails to sync with gnutls update to 3.5.13
Date: Wed, 20 Jun 2018 19:17:47 +0000
Message-ID: <26549.c398865392@nixpkgs.nixlore.dev>
In-Reply-To: <26549@nixpkgs.nixlore.dev>
References: <26549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26549#issuecomment-398865392
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had this exact issue, and my problem was that I didn't set `services.taskserver.fqdn` to my domain, so the certificate that got used had this set to the default "localhost", this however should be the same as the `taskd.server` setting (minus port) in the client.

To solve it I set `fqdn` to the correct domain, removed the `/var/lib/taskserver` directory, and restarted the service with `systemctl restart taskserver`.

Here is my config: https://github.com/Infinisil/system/blob/1e4c6f6d74ce47322e6810903afae5fa2254ad0b/config/new-modules/task.nix
