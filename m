From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.34
Date: Mon, 23 Sep 2019 12:19:41 +0000
Message-ID: <68608.c534074290@nixpkgs.nixlore.dev>
In-Reply-To: <68608@nixpkgs.nixlore.dev>
References: <68608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68608#issuecomment-534074290
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gnome-shell gets `cap_sys_nice+eip` when run, not just `+ep`. This looks like a limitation with the nixos security wrappers (ambient -> inheritable): https://github.com/NixOS/nixpkgs/blob/53bfd2c7ec149a2f7e2b150db5657760419cbe38/nixos/modules/security/wrappers/wrapper.c#L226-L229

In particular this makes launching epiphany from gnome-shell crash here (bwrap do not want to act when it's not setuid, but have caps set)
https://github.com/containers/bubblewrap/blob/93047df6052034989a576de55a6fe2cce05f3524/bubblewrap.c#L762-L768

Other than that I think 3.34 is ready to go :)
