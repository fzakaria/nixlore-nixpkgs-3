From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic-pi: 2.9.0 -> 3.0.1
Date: Fri, 06 Oct 2017 08:23:27 +0000
Message-ID: <30131.c334691063@nixpkgs.nixlore.dev>
In-Reply-To: <30131@nixpkgs.nixlore.dev>
References: <30131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30131#issuecomment-334691063
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What else do I need to test this? Currently it is outputting this error message:

Sonic Pi Boot Error Report
==================

System Information
----------------

* Sonic Pi version: 3.0.1
* OS: NixOS 18.03.git.5ed6372 (Impala)

GUI Log
-------

**`/home/joerg/.sonic-pi/log/gui.log`**
```
[GUI] - Detecting port numbers...
[GUI] - GUI OSC listen port 4558
[GUI] -    port: 4558 [OK]
[GUI] - Server OSC listen port 4557
[GUI] -    port: 4557 [OK]
[GUI] - Server incoming OSC cues port 4559
[GUI] -    port: 4559 [OK]
[GUI] - Scsynth port 4556
[GUI] -    port: 4556 [OK]
[GUI] - Server OSC out port 4558
[GUI] - GUI OSC out port 4557
[GUI] - Scsynth send port 4556
[GUI] - Erlang router port 4560
[GUI] -    port: 4560 [OK]
[GUI] - OSC MIDI out port 4561
[GUI] -    port: 4561 [OK]
[GUI] - OSC MIDI in port 4562
[GUI] -    port: 4562 [OK]
[GUI] - Init script completed
[GUI] - using default editor colours
[GUI] - launching Sonic Pi Server:
[GUI] - starting UDP OSC Server on port 4558...
[GUI] - UDP OSC Server ready and listening
[GUI] - Ruby server pid registered: 19298
[GUI] - waiting for Sonic Pi Server to boot...
............................................................
[GUI] - Critical error! Could not boot Sonic Pi Server.
[GUI] - stopping UDP OSC Server...
[GUI] - UDP OSC Server no longer listening

```
Server Errors
-------------

**`/home/joerg/.sonic-pi/log/server-errors.log`**
```
Cannot connect to server socket err = No such file or directory
Cannot connect to server request channel
Cannot connect to server socket err = No such file or directory
Cannot connect to server request channel
Cannot connect to server socket err = No such file or directory
Cannot connect to server request channel
Cannot connect to server socket err = No such file or directory
Cannot connect to server request channel
Cannot connect to server socket err = No such file or directory
Cannot connect to server request channel
Cannot connect to server socket err = No such file or directory
Cannot connect to server request channel
jack server is not running or cannot be started
JackShmReadWritePtr::~JackShmReadWritePtr - Init not done for -1, skipping unlock
JackShmReadWritePtr::~JackShmReadWritePtr - Init not done for -1, skipping unlock
terminate called without an active exception

```
Server Output
-------------

**`/home/joerg/.sonic-pi/log/server-output.log`**
```
Sonic Pi server booting...
Using protocol: udp
Detecting port numbers...
Send port: 4558
Listen port: 4557
  - OK
Scsynth port: 4556
  - OK
Scsynth send port: 4556
  - OK
OSC cues port: 4559
  - OK
Erlang port: 4560
  - OK
OSC MIDI out port: 4561
  - OK
OSC MIDI in port: 4562
  - OK
Booting server...


Booting Sonic Pi
----------------

Booting on Linux
Jackd not running on system. Starting...
Boot - Starting the SuperCollider server...
Boot - scsynth -u 4556 -m 131072 -a 1024 -D 0 -R 0 -l 1 -i 16 -o 16 -b 4096
Started [19334] [-] scsynth -u 4556 -m 131072 -a 1024 -D 0 -R 0 -l 1 -i 16 -o 16 -b 4096 [-] /run/user/1000/sonic-pi-pids/19334
Failed to start server: SIGTERM
/nix/store/m9pgl3ayjfdfiqia68dvd8c61hjkrfv2-sonic-pi-3.0.1/app/server/sonicpi/lib/sonicpi/util.rb:553:in `wait'
/nix/store/m9pgl3ayjfdfiqia68dvd8c61hjkrfv2-sonic-pi-3.0.1/app/server/sonicpi/lib/sonicpi/util.rb:553:in `kill_and_deregister_process'
/nix/store/m9pgl3ayjfdfiqia68dvd8c61hjkrfv2-sonic-pi-3.0.1/app/server/sonicpi/lib/sonicpi/scsynthexternal.rb:224:in `rescue in boot_and_wait'
/nix/store/m9pgl3ayjfdfiqia68dvd8c61hjkrfv2-sonic-pi-3.0.1/app/server/sonicpi/lib/sonicpi/scsynthexternal.rb:221:in `boot_and_wait'
/nix/store/m9pgl3ayjfdfiqia68dvd8c61hjkrfv2-sonic-pi-3.0.1/app/server/sonicpi/lib/sonicpi/scsynthexternal.rb:382:in `boot_server_linux'
/nix/store/m9pgl3ayjfdfiqia68dvd8c61hjkrfv2-sonic-pi-3.0.1/app/server/sonicpi/lib/sonicpi/scsynthexternal.rb:151:in `boot'
/nix/store/m9pgl3ayjfdfiqia68dvd8c61hjkrfv2-sonic-pi-3.0.1/app/server/sonicpi/lib/sonicpi/scsynthexternal.rb:37:in `initialize'
/nix/store/m9pgl3ayjfdfiqia68dvd8c61hjkrfv2-sonic-pi-3.0.1/app/server/sonicpi/lib/sonicpi/server.rb:77:in `new'
/nix/store/m9pgl3ayjfdfiqia68dvd8c61hjkrfv2-sonic-pi-3.0.1/app/server/sonicpi/lib/sonicpi/server.rb:77:in `initialize'
/nix/store/m9pgl3ayjfdfiqia68dvd8c61hjkrfv2-sonic-pi-3.0.1/app/server/sonicpi/lib/sonicpi/studio.rb:183:in `new'
/nix/store/m9pgl3ayjfdfiqia68dvd8c61hjkrfv2-sonic-pi-3.0.1/app/server/sonicpi/lib/sonicpi/studio.rb:183:in `init_scsynth'
/nix/store/m9pgl3ayjfdfiqia68dvd8c61hjkrfv2-sonic-pi-3.0.1/app/server/sonicpi/lib/sonicpi/studio.rb:56:in `initialize'
/nix/store/m9pgl3ayjfdfiqia68dvd8c61hjkrfv2-sonic-pi-3.0.1/app/server/sonicpi/lib/sonicpi/lang/sound.rb:125:in `new'
/nix/store/m9pgl3ayjfdfiqia68dvd8c61hjkrfv2-sonic-pi-3.0.1/app/server/sonicpi/lib/sonicpi/lang/sound.rb:125:in `block (2 levels) in included'
/nix/store/m9pgl3ayjfdfiqia68dvd8c61hjkrfv2-sonic-pi-3.0.1/app/gui/qt/../../../app/server/bin/sonic-pi-server.rb:177:in `new'
/nix/store/m9pgl3ayjfdfiqia68dvd8c61hjkrfv2-sonic-pi-3.0.1/app/gui/qt/../../../app/server/bin/sonic-pi-server.rb:177:in `<main>'
Server is exiting.
Shutting down GUI...
Goodbye :-)

```
Scsynth Output
--------------

**`/home/joerg/.sonic-pi/log/scsynth.log`**
```
# Starting SuperCollider 2017-10-06 09:18:33
could not initialize audio.

```
Process Log
--------------

**`/home/joerg/.sonic-pi/log/processes.log`**
```


Clearing pids: []
No pids to clear :-)
Started [19298] [-] ruby -E utf-8 /nix/store/m9pgl3ayjfdfiqia68dvd8c61hjkrfv2-sonic-pi-3.0.1/app/gui/qt/../../../app/server/bin/sonic-pi-server.rb -u 4557 4558 4556 4556 4559 4560 4561 4562 [-] /run/user/1000/sonic-pi-pids/19298
Started [19334] [-] scsynth -u 4556 -m 131072 -a 1024 -D 0 -R 0 -l 1 -i 16 -o 16 -b 4096 [-] /run/user/1000/sonic-pi-pids/19334


Clearing pids: ["19334", "19298"]

Clearing [19334]
  -- command scsynth -u 4556 -m 131072 -a 1024 -D 0 -R 0 -l 1 -i 16 -o 16 -b 4096
  -- removing /run/user/1000/sonic-pi-pids/19334

Clearing [19298]
  -- command ruby -E utf-8 /nix/store/m9pgl3ayjfdfiqia68dvd8c61hjkrfv2-sonic-pi-3.0.1/app/gui/qt/../../../app/server/bin/sonic-pi-server.rb -u 4557 4558 4556 4556 4559 4560 4561 4562
  -- removing /run/user/1000/sonic-pi-pids/19298
  -- politely killing 19298



```
