From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: USB redirect broken in virt-viewer
Date: Fri, 09 Mar 2018 14:01:56 +0000
Message-ID: <36533.c371820031@nixpkgs.nixlore.dev>
In-Reply-To: <36533@nixpkgs.nixlore.dev>
References: <36533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36533#issuecomment-371820031
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

USB redirect requires a setuid wrapper (which cannot be included in the package), see #35214 .
Please activate this in `configuration.nix` as shown here: https://github.com/NixOS/nixpkgs/pull/35214#pullrequestreview-97783209 and test again.
