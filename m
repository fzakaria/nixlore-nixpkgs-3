From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emby: DLNA components fail to start/run
Date: Mon, 20 Mar 2017 00:04:22 +0000
Message-ID: <24093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24093
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After enabling the emby service on Nix 17.03, things seem to mostly work great (hooray!) but DLNA doesn't work.  Investigating a bit this seems to be due to some problem while creating/configuring the necessary sockets.

Observed behavior is I'm unable to see DLNA devices on the network.

Relevant bit from server log:
```
2017-03-19 17:13:54.2491 Info App: Starting entry point Emby.Dlna.DlnaProfileEntryPoint
2017-03-19 17:13:54.2491 Info App: Entry point completed: Emby.Dlna.DlnaProfileEntryPoint. Duration: 2.6E-05 seconds
2017-03-19 17:13:54.2491 Info App: Starting entry point Emby.Dlna.Main.DlnaEntryPoint
2017-03-19 17:13:54.3161 Error Dlna: Error starting ssdp handlers
	*** Error Report ***
	Version: 3.2.4.0
	Command line: /nix/store/2x3kyck9gxcfnmxq1ippx9vn1br4gkqp-emby-3.2.4/bin/MediaBrowser.Server.Mono.exe -ffmpeg /nix/store/c9wwsf2sl3yggh15zqa1sxcgkvy831bq-ffmpeg-3.1.7-bin/bin/ffmpeg -ffprobe /nix/store/c9wwsf2sl3yggh15zqa1sxcgkvy831bq-ffmpeg-3.1.7-bin/bin/ffprobe
	Operating system: Unix 4.9.13.0
	64-Bit OS: True
	64-Bit Process: True
	Mono: 4.6.0 (Stable 4.6.0.182/3ed2bba Sat Mar 18 16:23:51 UTC 2017)
	Processor count: 8
	Program data path: /var/lib/emby/ProgramData-Server
	Application directory: /nix/store/2x3kyck9gxcfnmxq1ippx9vn1br4gkqp-emby-3.2.4/bin
	System.Net.Sockets.SocketException (0x80004005): Protocol option not supported
	  at System.Net.Sockets.Socket.SetSocketOption (System.Net.Sockets.SocketOptionLevel optionLevel, System.Net.Sockets.SocketOptionName optionName, System.Int32 optionValue) [0x0006d] in <ae4a5672e28e4473b7bfd6b7dc9718e2>:0 
	  at Emby.Common.Implementations.Net.SocketFactory.CreateUdpMulticastSocket (System.String ipAddress, System.Int32 multicastTimeToLive, System.Int32 localPort) [0x0006c] in <8e9ecee01d34431081e6e23647892497>:0 
	System.Net.Sockets.SocketException
	  at System.Net.Sockets.Socket.SetSocketOption (System.Net.Sockets.SocketOptionLevel optionLevel, System.Net.Sockets.SocketOptionName optionName, System.Int32 optionValue) [0x0006d] in <ae4a5672e28e4473b7bfd6b7dc9718e2>:0 
	  at Emby.Common.Implementations.Net.SocketFactory.CreateUdpMulticastSocket (System.String ipAddress, System.Int32 multicastTimeToLive, System.Int32 localPort) [0x0006c] in <8e9ecee01d34431081e6e23647892497>:0 
	
2017-03-19 17:13:54.3178 Error Dlna: Error registering endpoint
	*** Error Report ***
	Version: 3.2.4.0
	Command line: /nix/store/2x3kyck9gxcfnmxq1ippx9vn1br4gkqp-emby-3.2.4/bin/MediaBrowser.Server.Mono.exe -ffmpeg /nix/store/c9wwsf2sl3yggh15zqa1sxcgkvy831bq-ffmpeg-3.1.7-bin/bin/ffmpeg -ffprobe /nix/store/c9wwsf2sl3yggh15zqa1sxcgkvy831bq-ffmpeg-3.1.7-bin/bin/ffprobe
	Operating system: Unix 4.9.13.0
	64-Bit OS: True
	64-Bit Process: True
	Mono: 4.6.0 (Stable 4.6.0.182/3ed2bba Sat Mar 18 16:23:51 UTC 2017)
	Processor count: 8
	Program data path: /var/lib/emby/ProgramData-Server
	Application directory: /nix/store/2x3kyck9gxcfnmxq1ippx9vn1br4gkqp-emby-3.2.4/bin
	System.NullReferenceException: Object reference not set to an instance of an object
	  at Emby.Dlna.Main.DlnaEntryPoint+<RegisterServerEndpoints>d__36.MoveNext () [0x00044] in <51d32b087d0a4188b54ba80a5d0bd5df>:0 
	--- End of stack trace from previous location where exception was thrown ---
	  at System.Runtime.ExceptionServices.ExceptionDispatchInfo.Throw () [0x0000c] in <4952428b354e47caa24a27798d61cd88>:0 
	  at System.Runtime.CompilerServices.TaskAwaiter.ThrowForNonSuccess (System.Threading.Tasks.Task task) [0x0004e] in <4952428b354e47caa24a27798d61cd88>:0 
	  at System.Runtime.CompilerServices.TaskAwaiter.HandleNonSuccessAndDebuggerNotification (System.Threading.Tasks.Task task) [0x0002e] in <4952428b354e47caa24a27798d61cd88>:0 
	  at System.Runtime.CompilerServices.TaskAwaiter.ValidateEnd (System.Threading.Tasks.Task task) [0x0000b] in <4952428b354e47caa24a27798d61cd88>:0 
	  at System.Runtime.CompilerServices.ConfiguredTaskAwaitable+ConfiguredTaskAwaiter.GetResult () [0x00000] in <4952428b354e47caa24a27798d61cd88>:0 
	  at Emby.Dlna.Main.DlnaEntryPoint+<StartDlnaServer>d__35.MoveNext () [0x0006f] in <51d32b087d0a4188b54ba80a5d0bd5df>:0 
	System.NullReferenceException
	  at Emby.Dlna.Main.DlnaEntryPoint+<RegisterServerEndpoints>d__36.MoveNext () [0x00044] in <51d32b087d0a4188b54ba80a5d0bd5df>:0 
	--- End of stack trace from previous location where exception was thrown ---
	  at System.Runtime.ExceptionServices.ExceptionDispatchInfo.Throw () [0x0000c] in <4952428b354e47caa24a27798d61cd88>:0 
	  at System.Runtime.CompilerServices.TaskAwaiter.ThrowForNonSuccess (System.Threading.Tasks.Task task) [0x0004e] in <4952428b354e47caa24a27798d61cd88>:0 
	  at System.Runtime.CompilerServices.TaskAwaiter.HandleNonSuccessAndDebuggerNotification (System.Threading.Tasks.Task task) [0x0002e] in <4952428b354e47caa24a27798d61cd88>:0 
	  at System.Runtime.CompilerServices.TaskAwaiter.ValidateEnd (System.Threading.Tasks.Task task) [0x0000b] in <4952428b354e47caa24a27798d61cd88>:0 
	  at System.Runtime.CompilerServices.ConfiguredTaskAwaitable+ConfiguredTaskAwaiter.GetResult () [0x00000] in <4952428b354e47caa24a27798d61cd88>:0 
	  at Emby.Dlna.Main.DlnaEntryPoint+<StartDlnaServer>d__35.MoveNext () [0x0006f] in <51d32b087d0a4188b54ba80a5d0bd5df>:0 
	
2017-03-19 17:13:54.3178 Info App: Entry point completed: Emby.Dlna.Main.DlnaEntryPoint. Duration: 0.068887 seconds
```
I tried using different versions of Emby (including latest) and Mono, but no luck.  In particular it seems Emby requires Mono 4.6.2 while we are using 4.6.0--but bumping our mono version didn't change this behavior, neither did using 4.4 or 4.2 (it failed to run with 4.2 if I remember correctly).

### Steps to reproduce

* Enable emby service in `configuration.nix`
* Go to `http://localhost:8096`, complete setup wizard
* Browse to server dashboard/settings and inspect most recent server log
* (Alternatively, try to use DLNA functionality)

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
**`17.03beta501.acb7958`**
* Nix version: (run `nix-env --version`)
**`nix-env (Nix) 1.11.7`**
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
**`"17.03beta501.acb7958"`**

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24093
