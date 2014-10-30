From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wget: Update to 1.16 (fix CVE-2014-4877)
Date: Thu, 30 Oct 2014 09:00:43 +0000
Message-ID: <4728.c61061673@nixpkgs.nixlore.dev>
In-Reply-To: <4728@nixpkgs.nixlore.dev>
References: <4728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4728#issuecomment-61061673
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't build:

```
[pmake[2]: Entering directory `/tmp/nix-build-wget-1.16.drv-0/wget-1.16/doc'
[pbuilding wget.pod
[3s[a./texi2pod.pl -D VERSION="1.16" ./wget.texi wget.pod
/nix/store/j9z585f73bl8i5r0q9pvzwanc7xh5fns-bash-4.2-p51/bin/bash: ./texi2pod.pl: /usr/bin/env: bad interpreter: No such file or directory
make[2]: *** [wget.pod] Error 126
make[2]: Leaving directory `/tmp/nix-build-wget-1.16.drv-0/wget-1.16/doc'
[q[qmake[1]: *** [all-recursive] Error 1
make[1]: Leaving directory `/tmp/nix-build-wget-1.16.drv-0/wget-1.16'
[q[qmake: *** [all] Error 2
[q[q[qbuilder for `/nix/store/hkr3daf72h6yq7mwps9dl6dl13p73ksx-wget-1.16.drv' failed with exit code 2
error: build of `/nix/store/hkr3daf72h6yq7mwps9dl6dl13p73ksx-wget-1.16.drv' failed
```

Did you build with chroot enabled?
