From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appdaemon: 3.0.1 -> 3.0.2
Date: Thu, 01 Nov 2018 10:27:50 +0000
Message-ID: <49581.c434998596@nixpkgs.nixlore.dev>
In-Reply-To: <49581@nixpkgs.nixlore.dev>
References: <49581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49581#issuecomment-434998596
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49581&attempt_id=b752fe48-3634-4fb4-918e-62791a50152b)

Attempted: appdaemon

Partial log (click to expand)
```
        while True:
            # read HTTP response header as lines
>           byte = self._socket.recv(1)
E           ConnectionResetError: [Errno 54] Connection reset by peer

src/paho/mqtt/client.py:3011: ConnectionResetError
===================== 2 failed, 42 passed in 11.13 seconds =====================
builder for '/nix/store/9f87sksbx719mn894f4iai0r7baif52z-python3.6-paho-mqtt-1.4.0.drv' failed with exit code 1
cannot build derivation '/nix/store/5cmq86545sf97dp8xf4qrjzjm428ivxv-appdaemon-3.0.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/5cmq86545sf97dp8xf4qrjzjm428ivxv-appdaemon-3.0.2.drv' failed
```
