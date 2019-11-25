From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NFS4 server with Kerberos does not work
Date: Mon, 25 Nov 2019 15:24:30 +0000
Message-ID: <72722.c558204164@nixpkgs.nixlore.dev>
In-Reply-To: <72722@nixpkgs.nixlore.dev>
References: <72722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72722#issuecomment-558204164
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I was barking up the wrong tree. The example in the PR is now working, with two caveats:

1. file IDs are all messed up. This can be fixed by running `nfs-idmapd` on the client, but docs suggest that this is no longer necessary as it is replaced by the `nfsidmap` binary. I'm going to try on a few different distros to see what they do.
2. It is not possible to write to files as `root`, even if the corresponding kerberos principal exists. This may be intended behavior.
