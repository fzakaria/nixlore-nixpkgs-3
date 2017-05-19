From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix: GlusterFS python tools all have import errors
Date: Fri, 19 May 2017 14:54:03 +0000
Message-ID: <25709.rc117500187@nixpkgs.nixlore.dev>
In-Reply-To: <25709.rc117494666@nixpkgs.nixlore.dev>
References: <25709@nixpkgs.nixlore.dev> <25709.rc117494666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25709#discussion_r117500187
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/glusterfs.nix b/nixos/modules/services/network-filesystems/glusterfs.nix
> @@ -52,6 +52,8 @@ in
>  
>        preStart = ''
>          install -m 0755 -d /var/log/glusterfs
> +        mkdir -p /var/lib/glusterd/hooks/
> +        ${rsync}/bin/rsync -a ${glusterfs}/var/lib/glusterd/hooks/ /var/lib/glusterd/hooks/

@FRidh I do not know what gluster's assumptions are about these files being writable.

I believe the right way to do this is to have gluster not expect these files that are required for operation in `/var`, but inside its install prefix instead. People on the `#gluster` IRC channel seem to share this opinion.

I have filed an upstream bug about moving those files: https://bugzilla.redhat.com/show_bug.cgi?id=1452761
