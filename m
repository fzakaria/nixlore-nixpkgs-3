From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emby: 3.4.1.0 -> 3.5.2.0
Date: Thu, 20 Sep 2018 05:55:56 +0000
Message-ID: <46724.c423049164@nixpkgs.nixlore.dev>
In-Reply-To: <46724@nixpkgs.nixlore.dev>
References: <46724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46724#issuecomment-423049164
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As noticed in the OP, this happens on upgrade:
```
Sep 20 05:50:32 atmora systemd[1]: Starting Emby Media Server...
Sep 20 05:50:32 atmora systemd[1]: Started Emby Media Server.
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]: Info Main: Emby
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:         Command line: /nix/store/npzdaccqd0k37zb6zv6hzva5y5ifkjsj-emby-3.5.2.0/bin/MediaBrowser.Server.Mono.exe -ffmpeg /nix/store/3274k30sa4zfcprgy37dv4nazyal4lnj-ffmpeg-3.4.4-bin/bin/ffmpeg -ffprobe /nix/store/3274k30sa4zfcprgy37dv4nazyal4lnj-ffmpeg-3.4.4-bin/bin/ffprobe
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:         Operating system: Unix 4.14.67.1
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:         64-Bit OS: True
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:         64-Bit Process: True
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:         User Interactive: False
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:         Mono: 5.4.1.6 (tarball Sat Sep  1 11:04:27 UTC 2018)
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:         Processor count: 12
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:         Program data path: /var/lib/emby/ProgramData-Server
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:         Application directory: /nix/store/npzdaccqd0k37zb6zv6hzva5y5ifkjsj-emby-3.5.2.0/bin
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]: appHost.Init
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]: Info App: Application version: 3.5.2.0
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]: Info App: Loading assemblies
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]: Info App: File /var/lib/emby/ProgramData-Server/plugins/Emby.Server.CinemaMode.dll has version 1.0.0.0
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]: Info App: File /nix/store/npzdaccqd0k37zb6zv6hzva5y5ifkjsj-emby-3.5.2.0/bin/plugins/Emby.Server.CinemaMode.dll has version 1.0.2.0
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]: Error Main: UnhandledException
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:         *** Error Report ***
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:         Version: 3.5.2.0
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:         Command line: /nix/store/npzdaccqd0k37zb6zv6hzva5y5ifkjsj-emby-3.5.2.0/bin/MediaBrowser.Server.Mono.exe -ffmpeg /nix/store/3274k30sa4zfcprgy37dv4nazyal4lnj-ffmpeg-3.4.4-bin/bin/ffmpeg -ffprobe /nix/store/3274k30sa4zfcprgy37dv4nazyal4lnj-ffmpeg-3.4.4-bin/bin/ffprobe
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:         Operating system: Unix 4.14.67.1
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:         64-Bit OS: True
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:         64-Bit Process: True
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:         User Interactive: False
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:         Mono: 5.4.1.6 (tarball Sat Sep  1 11:04:27 UTC 2018)
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:         Processor count: 12
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:         Program data path: /var/lib/emby/ProgramData-Server
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:         Application directory: /nix/store/npzdaccqd0k37zb6zv6hzva5y5ifkjsj-emby-3.5.2.0/bin
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:         System.UnauthorizedAccessException: Access to the path "/nix/store/npzdaccqd0k37zb6zv6hzva5y5ifkjsj-emby-3.5.2.0/bin/plugins/Emby.Server.CinemaMode.dll" or "/var/lib/emby/ProgramData-Server/plugins/Emby.Server.CinemaMode.dll" is denied.
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:           at System.IO.File.Copy (System.String sourceFileName, System.String destFileName, System.Boolean overwrite) [0x00192] in <165e7296ada2455698e747aff47d9ebc>:0
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:           at Emby.Server.Implementations.ApplicationHost.CopyPlugins (System.String source, System.String target) [0x0008f] in <ea7199aea78e429a84e168a1e154646a>:0
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:           at Emby.Server.Implementations.ApplicationHost.GetPluginAssemblies () [0x00023] in <ea7199aea78e429a84e168a1e154646a>:0
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:           at Emby.Server.Implementations.ApplicationHost.GetComposablePartAssemblies () [0x00000] in <ea7199aea78e429a84e168a1e154646a>:0
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:           at Emby.Server.Implementations.ApplicationHost.DiscoverTypes () [0x00015] in <ea7199aea78e429a84e168a1e154646a>:0
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:           at Emby.Server.Implementations.ApplicationHost.Init () [0x0009b] in <ea7199aea78e429a84e168a1e154646a>:0
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:           at MediaBrowser.Server.Mono.MainClass.RunApplication (Emby.Server.Implementations.ServerApplicationPaths appPaths, MediaBrowser.Model.Logging.ILogManager logManager, Emby.Server.Implementations.StartupOptions options) [0x000c2] in <674f05e6c9e14fbaa7955ba5ed6025ed>:0
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:           at MediaBrowser.Server.Mono.MainClass.Main (System.String[] args) [0x0009c] in <674f05e6c9e14fbaa7955ba5ed6025ed>:0
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:         System.UnauthorizedAccessException
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:           at System.IO.File.Copy (System.String sourceFileName, System.String destFileName, System.Boolean overwrite) [0x00192] in <165e7296ada2455698e747aff47d9ebc>:0
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:           at Emby.Server.Implementations.ApplicationHost.CopyPlugins (System.String source, System.String target) [0x0008f] in <ea7199aea78e429a84e168a1e154646a>:0
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:           at Emby.Server.Implementations.ApplicationHost.GetPluginAssemblies () [0x00023] in <ea7199aea78e429a84e168a1e154646a>:0
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:           at Emby.Server.Implementations.ApplicationHost.GetComposablePartAssemblies () [0x00000] in <ea7199aea78e429a84e168a1e154646a>:0
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:           at Emby.Server.Implementations.ApplicationHost.DiscoverTypes () [0x00015] in <ea7199aea78e429a84e168a1e154646a>:0
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:           at Emby.Server.Implementations.ApplicationHost.Init () [0x0009b] in <ea7199aea78e429a84e168a1e154646a>:0
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:           at MediaBrowser.Server.Mono.MainClass.RunApplication (Emby.Server.Implementations.ServerApplicationPaths appPaths, MediaBrowser.Model.Logging.ILogManager logManager, Emby.Server.Implementations.StartupOptions options) [0x000c2] in <674f05e6c9e14fbaa7955ba5ed6025ed>:0
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:           at MediaBrowser.Server.Mono.MainClass.Main (System.String[] args) [0x0009c] in <674f05e6c9e14fbaa7955ba5ed6025ed>:0
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]: UnhandledException
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]: System.UnauthorizedAccessException: Access to the path "/nix/store/npzdaccqd0k37zb6zv6hzva5y5ifkjsj-emby-3.5.2.0/bin/plugins/Emby.Server.CinemaMode.dll" or "/var/lib/emby/ProgramData-Server/plugins/Emby.Server.CinemaMode.dll" is denied.
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:   at System.IO.File.Copy (System.String sourceFileName, System.String destFileName, System.Boolean overwrite) [0x00192] in <165e7296ada2455698e747aff47d9ebc>:0
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:   at Emby.Server.Implementations.ApplicationHost.CopyPlugins (System.String source, System.String target) [0x0008f] in <ea7199aea78e429a84e168a1e154646a>:0
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:   at Emby.Server.Implementations.ApplicationHost.GetPluginAssemblies () [0x00023] in <ea7199aea78e429a84e168a1e154646a>:0
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:   at Emby.Server.Implementations.ApplicationHost.GetComposablePartAssemblies () [0x00000] in <ea7199aea78e429a84e168a1e154646a>:0
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:   at Emby.Server.Implementations.ApplicationHost.DiscoverTypes () [0x00015] in <ea7199aea78e429a84e168a1e154646a>:0
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:   at Emby.Server.Implementations.ApplicationHost.Init () [0x0009b] in <ea7199aea78e429a84e168a1e154646a>:0
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:   at MediaBrowser.Server.Mono.MainClass.RunApplication (Emby.Server.Implementations.ServerApplicationPaths appPaths, MediaBrowser.Model.Logging.ILogManager logManager, Emby.Server.Implementations.StartupOptions options) [0x000c2] in <674f05e6c9e14fbaa7955ba5ed6025ed>:0
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:   at MediaBrowser.Server.Mono.MainClass.Main (System.String[] args) [0x0009c] in <674f05e6c9e14fbaa7955ba5ed6025ed>:0
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]: System.UnauthorizedAccessException
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:   at System.IO.File.Copy (System.String sourceFileName, System.String destFileName, System.Boolean overwrite) [0x00192] in <165e7296ada2455698e747aff47d9ebc>:0
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:   at Emby.Server.Implementations.ApplicationHost.CopyPlugins (System.String source, System.String target) [0x0008f] in <ea7199aea78e429a84e168a1e154646a>:0
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:   at Emby.Server.Implementations.ApplicationHost.GetPluginAssemblies () [0x00023] in <ea7199aea78e429a84e168a1e154646a>:0
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:   at Emby.Server.Implementations.ApplicationHost.GetComposablePartAssemblies () [0x00000] in <ea7199aea78e429a84e168a1e154646a>:0
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:   at Emby.Server.Implementations.ApplicationHost.DiscoverTypes () [0x00015] in <ea7199aea78e429a84e168a1e154646a>:0
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:   at Emby.Server.Implementations.ApplicationHost.Init () [0x0009b] in <ea7199aea78e429a84e168a1e154646a>:0
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:   at MediaBrowser.Server.Mono.MainClass.RunApplication (Emby.Server.Implementations.ServerApplicationPaths appPaths, MediaBrowser.Model.Logging.ILogManager logManager, Emby.Server.Implementations.StartupOptions options) [0x000c2] in <674f05e6c9e14fbaa7955ba5ed6025ed>:0
Sep 20 05:50:33 atmora MediaBrowser.Server.Mono[32209]:   at MediaBrowser.Server.Mono.MainClass.Main (System.String[] args) [0x0009c] in <674f05e6c9e14fbaa7955ba5ed6025ed>:0
Sep 20 05:50:33 atmora systemd[1]: emby.service: Main process exited, code=exited, status=5/NOTINSTALLED
Sep 20 05:50:33 atmora systemd[1]: emby.service: Failed with result 'exit-code'.
Sep 20 05:50:33 atmora systemd[1]: emby.service: Service hold-off time over, scheduling restart.
Sep 20 05:50:33 atmora systemd[1]: emby.service: Scheduled restart job, restart counter is at 5.
Sep 20 05:50:33 atmora systemd[1]: Stopped Emby Media Server.
Sep 20 05:50:33 atmora systemd[1]: emby.service: Start request repeated too quickly.
Sep 20 05:50:33 atmora systemd[1]: emby.service: Failed with result 'exit-code'.
Sep 20 05:50:33 atmora systemd[1]: Failed to start Emby Media Server.
```
I was able to fix this by adding u+w permissions on *.dll in `/var/lib/emby/ProgramData-Server/plugins`. I guess it expects to be able to write to those?
