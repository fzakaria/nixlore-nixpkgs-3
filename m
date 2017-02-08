From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pcsclite: refactor
Date: Wed, 08 Feb 2017 15:59:36 +0000
Message-ID: <21991.c278369755@nixpkgs.nixlore.dev>
In-Reply-To: <21991@nixpkgs.nixlore.dev>
References: <21991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21991#issuecomment-278369755
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try and take a look - I'm not sure why the python smartcard library would upset your system, it should be dormant unless installed/used and it wasn't part of Nix until the first commit was merged.

I have noticed some issues around sleeping my laptop causing GPG to stop working, and the fix was to restart the pcsclite daemon (although sudo gpg2 --card-status worked before restart) so I wondered it it was a permissions problem. My system also has additional udev entries to support U2F so I haven't isolated the problem yet.

Is it possible that reverting the commit and then runningnixos-rebuild switch restarted pcsclite?

(reposted from the correct account)
