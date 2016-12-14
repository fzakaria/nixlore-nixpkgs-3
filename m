From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ntpd.service does not shut down cleanly
Date: Wed, 14 Dec 2016 14:25:06 +0000
Message-ID: <21136.c267046377@nixpkgs.nixlore.dev>
In-Reply-To: <21136@nixpkgs.nixlore.dev>
References: <21136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21136#issuecomment-267046377
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, this is just an ordinary mutex. In this situation I would have expect that the process is reaped by systemd - maybe the SIGTERM signal was masked by ntpd? I wonder if `systemd.services.ntpd.serviceConfig.Type = "simple";` and `services.ntp.extraFlags = ["-n"]` could fix the problem.
