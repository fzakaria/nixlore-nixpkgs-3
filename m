From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] No require file
Date: Mon, 07 Apr 2014 15:32:45 +0000
Message-ID: <2160.c39745206@nixpkgs.nixlore.dev>
In-Reply-To: <2160@nixpkgs.nixlore.dev>
References: <2160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2160#issuecomment-39745206
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it mostly is about `requireFile`. The use of `requireFile` makes it impossible to install a package (and by extension, a NixOS module that depends on it) automatically. Since the point of a package manager is to automate installation, that's a big problem. Essentially, if a package shows up in "nix-env -qa", users should be able to expect that "nix-env -i" installs it without further intervention.

However, if we hide unfree packages by default (#2134), this becomes less of an issue, since then the user explicit has to ask for it.
