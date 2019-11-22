From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NFS4 server with Kerberos does not work
Date: Fri, 22 Nov 2019 15:59:23 +0000
Message-ID: <72722.c557588956@nixpkgs.nixlore.dev>
In-Reply-To: <72722@nixpkgs.nixlore.dev>
References: <72722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72722#issuecomment-557588956
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @rnhmjoj 
Thanks for trying to replicate this.

**Note1**: you don't need to add these nfs principals to the ACL. ACL is only used for principals that want to change the kerberos database itself. `admin/admin` is useful, although default, so the entire block can be removed (changed to `realms."NFS.TEST" = {}` which declares the realm but keeps everything as default.

**Note2**: It seems you are missing steps to add the principals to each machine's keytab:
```
# add to keytabs (below add principals
$server->succeed("kadmin.local ktadd nfs/server.nfs.test");
$client->succeed("echo hunter2 | kadmin -p admin/admin ktadd nfs/client.nfs.test");
```
of course this might become a tricky race condition because when client starts, it might try to mount before the kerberos is in a useable state. perhaps adding `noauto` to the mount point and manually invoking `mount /data` from your test script will help.

**Note3**: you normally don't use passwords for non-human principals but rather use `add_principal -randkey`, but I can see how this is useful in this context for the test section.

I learned something new because of your example: `fsid=0` is very useful to remove the root path.
