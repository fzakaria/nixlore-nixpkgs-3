From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openjk crashes
Date: Sat, 18 Apr 2020 23:57:33 +0000
Message-ID: <85523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85523
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Single player mode of `openjk` crashes when you either start a new game or load a save game. I haven't played this game in a **long** time, so I'm not sure when this started :man_shrugging:

**To Reproduce**
Steps to reproduce the behavior:
1. add `environment.systemPackages = [ pkgs.openjk ];` to `configuration.nix`
2. run the single player game, then start a new file or load a save game
3. observe crash

**Expected behavior**
No crash.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
```
~> /nix/store/c6j51qnl7n6vlnpfcsln7czmxgsky9bs-OpenJK-2019-10-25/opt/JediAcademy/openjk_sp.x86_64                                                                                                   
OpenJK: v1.0.1.1 linux-x86_64 Jan  1 1970
Initialising zone memory .....
----- FS_Startup -----
Current search path:
/home/aaron/.local/share/openjk/base/assets3.pk3 (16 files)
/home/aaron/.local/share/openjk/base/assets2.pk3 (62 files)
/home/aaron/.local/share/openjk/base/assets1.pk3 (8320 files)
/home/aaron/.local/share/openjk/base/assets0.pk3 (15346 files)
/home/aaron/.local/share/openjk/base
/nix/store/c6j51qnl7n6vlnpfcsln7czmxgsky9bs-OpenJK-2019-10-25/opt/JediAcademy/base
    
----------------------
23744 files in pk3 files
execing default.cfg
execing openjk_sp.cfg
couldn't exec autoexec_sp.cfg
Running Jedi Academy Mode
...
Extended subtitles field to contain all voiceovers option.
UI menu load time = 518 milli seconds
------ Server Initialization ------
OpenJK: v1.0.1.1 linux-x86_64 Jan  1 1970
Server: yavin1
Sys_LoadSPGameDll(/home/aaron/.local/share/openjk/base/jagamex86_64.so) failed: "Failed loading /home/aaron/.local/share/openjk/base/jagamex86_64.so: /home/aaron/.local/share/openjk/base/jagamex86_64.so: cannot open shared object file: No such file or directory"
Sys_LoadSPGameDll(/nix/store/c6j51qnl7n6vlnpfcsln7czmxgsky9bs-OpenJK-2019-10-25/opt/JediAcademy/base/jagamex86_64.so) failed: "Failed loading /nix/store/c6j51qnl7n6vlnpfcsln7czmxgsky9bs-OpenJK-2019-10-25/opt/JediAcademy/base/jagamex86_64.so: /nix/store/c6j51qnl7n6vlnpfcsln7czmxgsky9bs-OpenJK-2019-10-25/opt/JediAcademy/base/jagamex86_64.so: cannot open shared object f"
Sys_LoadSPGameDll(/home/aaron/.local/share/openjk/base/jagamex86_64.so) failed: "Failed loading /home/aaron/.local/share/openjk/base/jagamex86_64.so: /home/aaron/.local/share/openjk/base/jagamex86_64.so: cannot open shared object file: No such file or directory"
Sys_LoadSPGameDll(/nix/store/c6j51qnl7n6vlnpfcsln7czmxgsky9bs-OpenJK-2019-10-25/opt/JediAcademy/base/jagamex86_64.so) failed: "Failed loading /nix/store/c6j51qnl7n6vlnpfcsln7czmxgsky9bs-OpenJK-2019-10-25/opt/JediAcademy/base/jagamex86_64.so: /nix/store/c6j51qnl7n6vlnpfcsln7czmxgsky9bs-OpenJK-2019-10-25/opt/JediAcademy/base/jagamex86_64.so: cannot open shared object f"
Sys_LoadSPGameDll(/home/aaron/.local/share/openjk/OpenJK/jagamex86_64.so) failed: "Failed loading /home/aaron/.local/share/openjk/OpenJK/jagamex86_64.so: /home/aaron/.local/share/openjk/OpenJK/jagamex86_64.so: cannot open shared object file: No such file or directory"
------- Game Initialization -------
gamename: OpenJK
gamedate: Jan  1 1970
tty]fish: “/nix/store/c6j51qnl7n6vlnpfcsln…” terminated by signal SIGSEGV (Address boundary error)
```
**Notify maintainers**

cc @gnidorah

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
~> nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                        
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/0rbnlnd1pvlpii8p72ybvvg672j2wc2f-bash-interactive-4.4-p23-dev
copying path '/nix/store/0rbnlnd1pvlpii8p72ybvvg672j2wc2f-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.32, NixOS, 20.03beta1355.0f920b05cbc (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03beta1355.0f920b05cbc, unstable-20.09pre217537.d96bd3394b7, bundix-18.09.2574.a7e559a5504"`
 - channels(aaron): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: openjk
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85523
