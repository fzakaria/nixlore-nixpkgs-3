From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: optimus -b primus
Date: Thu, 08 Oct 2015 09:36:31 +0000
Message-ID: <10282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10282
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LDPATH problem with primus

```
$ vblank_mode=0 optirun -b primus glxgears

[145099.138326] [ERROR]Accel/display bridge primus is not installed.

$ optirun -vvv glxgears

[145105.393264] [DEBUG]Reading file: /nix/store/dzx6ylg6q7f8yrb58bxz49vicwnapf97-bumblebee-3.2.1/etc/bu
[145105.393408] [INFO]Configured driver: nvidia
[145105.393638] [DEBUG]optirun version 3.2.1 starting...
[145105.393670] [DEBUG]Active configuration:
[145105.393675] [DEBUG] bumblebeed config file: /nix/store/dzx6ylg6q7f8yrb58bxz49vicwnapf97-bumblebee-3
[145105.393685] [DEBUG] X display: :8
[145105.393711] [DEBUG] LD_LIBRARY_PATH: /nix/store/hbdszg2p7ra6n7f1dgdya8h3br98baxl-bumblebee-env/lib::/nix/store/fq3f0nq7ssff42dldlwhbmh8imn88m1x-bumblebee-i686-env/lib
[145105.393722] [DEBUG] Socket path: /var/run/bumblebee.socket
[145105.393727] [DEBUG] Accel/display bridge: auto
[145105.393732] [DEBUG] VGL Compression: proxy
[145105.393742] [DEBUG] VGLrun extra options: 
[145105.393752] [DEBUG] Primus LD Path: /usr/lib/primus:/usr/lib32/primus
[145105.393780] [DEBUG]Using auto-detected bridge virtualgl
[145105.909972] [INFO]Response: Yes. X is active.

[145105.909992] [INFO]Running application using virtualgl.
[145105.910082] [DEBUG]Process vglrun started, PID 9398.
924 frames in 5.0 seconds = 184.592 FPS
```

You see: `Primus LD Path: /usr/lib/primus:/usr/lib32/primus`
[Here](https://github.com/Bumblebee-Project/Bumblebee/issues/417) similar issue solved.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10282
