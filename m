From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add spruned application and nixos module
Date: Sat, 17 Nov 2018 20:50:38 +0000
Message-ID: <50382.c439646649@nixpkgs.nixlore.dev>
In-Reply-To: <50382@nixpkgs.nixlore.dev>
References: <50382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50382#issuecomment-439646649
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DynamicUser didn't seem to work, but it seems to work ok as a user service.

v2 -> v3:

```diff
1:  f4f6217cfb1 = 1:  8fdb7dbb5a7 altcoins: remove haskellPackages from input arguments
2:  31b93d6b70e = 2:  e664d19caff python: pycoin: init at 0.80
3:  c6018ab3f51 = 3:  03ee97f0d43 python: apply-default: init at 0.1.1
4:  f8b62675675 = 4:  7715ba1d5c9 python: jsonrpcserver: init at 3.5.6

5:  9232550f85b ! 5:  e34041c3b76 spruned: init at 0.0.4b4
@@ -55,6 +55,9 @@
 +  patchPhase = ''
 +    sed -i 's,import spruned,,;s,spruned.__version__,"${version}",' setup.py
 +
++    substituteInPlace spruned/application/tools.py \
++      --replace "subprocess.call(['ping" "subprocess.call(['/run/wrappers/bin/ping"
++
 +    substituteInPlace requirements.txt \
 +      --replace 'sqlalchemy==1.2.6' 'sqlalchemy==1.2.*' \
 +      --replace 'aiohttp==3.0.0b0' aiohttp \


6:  3ff5cc8aa37 ! 6:  8311ab29521 nixos/spruned: init module
@@ -64,14 +64,11 @@
 +  };
 +
 +  config = mkIf cfg.enable {
-+    systemd.services.spruned = {
++    systemd.user.services.spruned = {
 +      description = "spruned service";
 +      after = [ "local-fs.target" "network.target" ];
 +      wantedBy = [ "multi-user.target" ];
 +
-+      # needs ping
-+      path = [ pkgs.iputils ];
-+
 +      serviceConfig = {
 +        Restart = "on-abort";
 +        ExecStart = "${pkgs.spruned}/bin/spruned ${cliArgs}";
```
