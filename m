From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't set shells as default whenever enabled
Date: Sat, 25 Jan 2014 17:54:30 +0000
Message-ID: <1576.c33295093@nixpkgs.nixlore.dev>
In-Reply-To: <1576@nixpkgs.nixlore.dev>
References: <1576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1576#issuecomment-33295093
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it seems like those options are specifically designed to set the login shell. The fact that this shell will show up in the system $PATH, too, is just a a side-effect. You could just as well add the appropriate binaries to the `/nix/var/nix/profiles/default` profile (or add them to `systemPackages`, like @shlevy suggested).
