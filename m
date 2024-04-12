From: "justinvson-pd" <justinvson-pd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cifs-utils mount.cifs fails if using kerberos auth
Date: Fri, 12 Apr 2024 09:13:02 +0000
Message-ID: <34638.c2051363834@nixpkgs.nixlore.dev>
In-Reply-To: <34638@nixpkgs.nixlore.dev>
References: <34638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34638#issuecomment-2051363834
X-GitHub-Login: justinvson-pd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, smb mounts using cifs were broken until I added this line to /etc/request-key.conf:

`create dns_resolver * * /run/current-system/sw/bin/key.dns_resolver %k`

cifs mounts would just always fail with ENOKEY, 
mount error(126): Required key not available
Refer to the mount.cifs(8) manual page (e.g. man mount.cifs) and kernel log messages (dmesg)

with the nfs module's addition already being there:

`create id_resolver * * /nix/store/4mgp5ybsvnhh11082gf5gix22dq8xwnv-nfs-utils-2.6.2/bin/nfsidmap -t 600 %k %d`
