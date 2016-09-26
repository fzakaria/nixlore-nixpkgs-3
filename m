From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: use service files from upstream when possible
Date: Mon, 26 Sep 2016 10:02:52 +0000
Message-ID: <18973.c249529504@nixpkgs.nixlore.dev>
In-Reply-To: <18973@nixpkgs.nixlore.dev>
References: <18973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18973#issuecomment-249529504
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jokogr, correct `systemd.packages` makes the upstream unit files that we now copy in available.

The user services are only spawned by users actually logged on.

If somebody runs syncthing in "appliance mode" they will need to be able to specify the details of that, hence we leave the system services in.
