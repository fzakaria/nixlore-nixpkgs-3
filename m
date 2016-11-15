From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-wormhole: init at 0.8.1
Date: Tue, 15 Nov 2016 13:57:28 +0000
Message-ID: <20386.c260647624@nixpkgs.nixlore.dev>
In-Reply-To: <20386@nixpkgs.nixlore.dev>
References: <20386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20386#issuecomment-260647624
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The project is using [tox](https://github.com/warner/magic-wormhole/blob/master/tox.ini), but simply adding the following:

``` diff
diff --git a/pkgs/tools/misc/magic-wormhole/default.nix b/pkgs/tools/misc/magic-wormhole/default.nix
index 0085612..2923f50 100644
--- a/pkgs/tools/misc/magic-wormhole/default.nix
+++ b/pkgs/tools/misc/magic-wormhole/default.nix
@@ -11,7 +11,12 @@ pythonPackages.buildPythonApplication rec {
     sha256 = "1yh5nbhh9z1am2pqnb5qqyq1zjl1m7z6jnkmvry2q14qwspw9had";
   };

+  buildInputs = with pythonPackages; [ tox ];
+
+  checkPhase = "tox";
+
   propagatedBuildInputs = with pythonPackages; [ autobahn cffi click hkdf pynacl spake2 tqdm ];
   meta = {
     description = "Securely transfer data between computers";
     homepage = "https://github.com/warner/magic-wormhole";
```

failed with: `py27 installed: Error [Errno 2] No such file or directory while executing command git rev-parse,The directory '/homeless-shelter/.cache/pip/http' or its parent directory is not owned by the current user and the cache has been disabled. Please check the permissions and owner of that directory. If executing pip with sudo, you may want sudo's -H flag.,autobahn==0.16.1,cffi==1.9.1,click==6.6,constantly==15.1.0,funcsigs==1.0.2,hkdf==0.0.3,incremental==16.10.1,magic-wormhole==0.8.1,mock==2.0.0,pbr==1.10.0,pycparser==2.17,pyflakes==1.3.0,PyNaCl==1.0.1,six==1.10.0,spake2==0.7,tqdm==4.10.0,Twisted==16.5.0,txaio==2.5.2,zope.interface==4.3.2
`

Isn't the purpose of `tox` to run tests in many environment? I suppose Nix is already capable of doing this.

Why aren't the tests running when nix executes [this](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/build-python-package.nix#L71)?
