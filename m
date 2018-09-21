From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initial NixOS module for LIRC
Date: Fri, 21 Sep 2018 13:38:29 +0000
Message-ID: <32045.c423533825@nixpkgs.nixlore.dev>
In-Reply-To: <32045@nixpkgs.nixlore.dev>
References: <32045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32045#issuecomment-423533825
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works for me as long as I configure the PID file to be stored somewhere outside of `/run/lirc` I wonder if I am running into a systemd bug, possibly one that only affects `aarch64`. I don't have a lot of time to look into my issue right now, so I think we should just add `RuntimeDirectoryPreserve`, which will hopefully fix it for most people. If I get a chance, I will debug exactly what is going on with my system.
