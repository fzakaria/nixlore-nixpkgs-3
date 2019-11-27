From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/nfs: Allow Kerberized NFS
Date: Wed, 27 Nov 2019 15:47:14 +0000
Message-ID: <73989.c559142726@nixpkgs.nixlore.dev>
In-Reply-To: <73989@nixpkgs.nixlore.dev>
References: <73989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73989#issuecomment-559142726
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj - no, its needed for id-mapping in general. This is not turned on by default for `sec=sys` (i.e. not kerberos), but such a configuration is possible, see [here](https://unix.stackexchange.com/questions/438939/how-to-get-nfsv4-idmap-working-with-sec-sys). I assume this is the reason for #68106 as it doesn't mention kerberos anywhere.

It is also needed for CIFS, at least with kerberos, see #34638. I'm not familiar enough with it to know if this can also be necessary without kerberos - the [man page](https://linux.die.net/man/8/cifs.idmap) doesn't mention it so it seems likely.

We can test for the presence of a NFS/CIFS filesystem before installing it, which seems sensible.
