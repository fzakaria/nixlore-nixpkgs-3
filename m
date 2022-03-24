From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot install Calico on Kubernetes
Date: Thu, 24 Mar 2022 16:26:43 +0000
Message-ID: <53601.c1077809519@nixpkgs.nixlore.dev>
In-Reply-To: <53601@nixpkgs.nixlore.dev>
References: <53601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53601#issuecomment-1077809519
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still having trouble due to calico putting dynamically linked binaries in `/opt/cni/bin` which simply do not work on NixOS:
```
 error="plugin type=\"calico\" failed (delete): netplugin failed with no error message: fork/exec /opt/cni/bin/calico: no such file or directory"
```
