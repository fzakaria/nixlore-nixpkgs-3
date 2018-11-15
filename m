From: "aither64" <aither64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.ClusterSSH: init at 4.13.2
Date: Thu, 15 Nov 2018 16:35:43 +0000
Message-ID: <48857.c439104134@nixpkgs.nixlore.dev>
In-Reply-To: <48857@nixpkgs.nixlore.dev>
References: <48857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48857#issuecomment-439104134
X-GitHub-Login: aither64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse, yes, I'm using it and it works for me. The code you linked is used to find xterm (or some other configured terminal), so the hardcoded paths would be used if it weren't found already in `$PATH`, i.e. it will not find it on NixOS and exit. I guess we could add `/run/current-system/sw/bin` to the hardcoded list, but I think it is sufficient to rely on `$PATH` being set properly and having the terminal in it.
