From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mdmonitor service in 19.09 is misconfigured and fails to start
Date: Thu, 09 Apr 2020 12:25:18 +0000
Message-ID: <72394.c611499518@nixpkgs.nixlore.dev>
In-Reply-To: <72394@nixpkgs.nixlore.dev>
References: <72394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72394#issuecomment-611499518
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another problem:

When you change e.g. `environment.etc."mdadm.conf".text`, then `mdmonintor.service` is not restarted.

Also, once it has failed, a few times, it will not restart at all, and due to absence of a NixOS service module one cannot override it to restart forever.

Where is the service defined again?
