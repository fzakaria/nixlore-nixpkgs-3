From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Add makeWrapper to dependencies and nativeBuildInputs
Date: Thu, 22 Mar 2018 12:45:39 +0000
Message-ID: <37597.rc176406117@nixpkgs.nixlore.dev>
In-Reply-To: <37597.patch.d74bcbc8ad0d@nixpkgs.nixlore.dev>
References: <37597@nixpkgs.nixlore.dev> <37597.patch.d74bcbc8ad0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37597#discussion_r176406117
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/generic.nix b/pkgs/tools/filesystems/ceph/generic.nix
> @@ -159,6 +160,7 @@ stdenv.mkDerivation {
>  
>    postFixup = ''
>      wrapPythonPrograms
> +    wrapProgram $out/bin/ceph-mgr --set PYTHONPATH $out/lib/python2.7/site-packages

```diff
-    wrapProgram $out/bin/ceph-mgr --set PYTHONPATH $out/lib/python2.7/site-packages 
+    wrapProgram $out/bin/ceph-mgr --set PYTHONPATH $out/${python2Packages.python.sitePackages}
```
