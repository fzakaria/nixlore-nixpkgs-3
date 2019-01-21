From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enable i3pystatus tests
Date: Mon, 21 Jan 2019 09:35:19 +0000
Message-ID: <54409.c456006716@nixpkgs.nixlore.dev>
In-Reply-To: <54409@nixpkgs.nixlore.dev>
References: <54409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54409#issuecomment-456006716
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `pc` file is in the `dev` output. The issue here is that the python code cannot find `libpulse.so.0`:

https://github.com/enkore/i3pystatus/blob/0f4480e9916690cf5610d8a18cc1c2ce6768491f/i3pystatus/pulseaudio/pulse.py#L8

We are setting up the library path https://github.com/NixOS/nixpkgs/blob/6d4f3311d4b5662e2703cfd3278fd78bd972a56c/pkgs/applications/window-managers/i3/pystatus.nix#L27 but tests probably cannot see it. The proper way to fix this is to patch the python script itself to absolute path, see:

https://github.com/NixOS/nixpkgs/blob/6d4f3311d4b5662e2703cfd3278fd78bd972a56c/pkgs/applications/video/screenkey/default.nix#L26-L31
