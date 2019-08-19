From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timesyncd: run migration even if stateVersion is unset
Date: Mon, 19 Aug 2019 21:45:11 +0000
Message-ID: <66982.c522766338@nixpkgs.nixlore.dev>
In-Reply-To: <66982@nixpkgs.nixlore.dev>
References: <66982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66982#issuecomment-522766338
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that would be nice, but I'm not sure if it would work either. ```config.systemd.package.version``` will be 242 in all NixOS 19.09, so the check is only useful if you run it before upgrading. I think the solution is backporting the systemd patch.
