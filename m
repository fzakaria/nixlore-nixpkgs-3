From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 1.8.7 -> 1.9.1
Date: Sat, 17 Dec 2016 23:42:30 +0000
Message-ID: <21173.c267794233@nixpkgs.nixlore.dev>
In-Reply-To: <21173@nixpkgs.nixlore.dev>
References: <21173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21173#issuecomment-267794233
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hrmm.. have either of you used it with NFS? I've found a few issues:

 - vagrant tries to edit /etc/exports (which it can't, since it is read-only)
 - vagrant tries to restart nfsd through some means other than systemctl. 

so I've since stopped using nixos where I need vagrant + nfs.
