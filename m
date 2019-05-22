From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: drop LD_LIBRARY_PATH for opengl programs
Date: Wed, 22 May 2019 06:43:42 +0000
Message-ID: <11434.c494673920@nixpkgs.nixlore.dev>
In-Reply-To: <11434@nixpkgs.nixlore.dev>
References: <11434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11434#issuecomment-494673920
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once I remove `LD_LIBRARY_PATH` from `opengl.nix`, when I log in via LightDM (as supposed to SDDM or a console login), I still get this in `LD_LIBRARY_PATH`:  `/run/opengl-driver/lib:/nix/store/s98r8d73ajrmsgcmscbr2q2xicm2xx56-nvidia-x11-430.14-4.19.44`. Note how there's no 32-bit link and there is also the absolute path to the driver directory (which in my case does nothing because libraries are under `lib`). I'm pretty sure it's coming from [xserver.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/xserver.nix#L667). SDDM must be unsetting it while LightDM is letting it through to the user session.

We should remove this so it doesn't affect the session, and fix things as necessary by adding RUNPATH to programs that need it (X server, individual display managers, wayland stuff?). I will try with NVidia but cannot try other drivers.
