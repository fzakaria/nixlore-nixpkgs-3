From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NFS4 server with Kerberos does not work
Date: Fri, 22 Nov 2019 18:41:28 +0000
Message-ID: <72722.c557645747@nixpkgs.nixlore.dev>
In-Reply-To: <72722@nixpkgs.nixlore.dev>
References: <72722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72722#issuecomment-557645747
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note1: you don't need to add these nfs principals to the ACL. ACL is only used for principals that want to change the kerberos database itself. admin/admin is useful, although default, so the entire block can be removed (changed to realms."NFS.TEST" = {} which declares the realm but keeps everything as default.

This explains a lot of things. I did really get the point of the ACLs, thank you.

> of course this might become a tricky race condition because when client starts, it might try to mount before the kerberos is in a useable state. perhaps adding noauto to the mount point and manually invoking mount /data from your test script will help.

Yeah, I learned about this a little too late. 

> Note3: you normally don't use passwords for non-human principals but rather use add_principal -randkey, but I can see how this is useful in this context for the test section.

You're right but doesn't that requires to copy the keytab over to the client? It's kind of tricky to move files between hosts in the simulation...
