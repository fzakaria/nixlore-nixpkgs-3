From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cifs-utils mount.cifs fails if using kerberos auth
Date: Sun, 26 Nov 2023 11:51:29 +0000
Message-ID: <34638.c1826762457@nixpkgs.nixlore.dev>
In-Reply-To: <34638@nixpkgs.nixlore.dev>
References: <34638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34638#issuecomment-1826762457
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `request-key` also looks at `/etc/request-key.d/*`, so packages like `cifs-utils` and/or modules can drop a file there (avoiding `keyutils` having to know the path to `cifs.upcall`). Looks like #73989 made the nfs module write `/etc/request-key.conf`: I think that should be a drop-in in /etc/request-key.conf.d so it can coexist with cifs.upcall more easily.

Does an approach like that sound reasonable? And does it seem better to do this in modules (similar to what the nfs module does) or in the relevant packages (keyutils, cifs-utils, nfs-utils)?

(I'd like to fix this as I just hit it via #265521. Looking at its source, `request-key` doesn't really do anything without configuration (it has no built-in actions, all calls to it will fail with "No matching action"). So especially with NixOS going to the trouble of patching the kernel so it can call `request-key`, also configuring `request-key` so it can do more than NFS would be nice.)
