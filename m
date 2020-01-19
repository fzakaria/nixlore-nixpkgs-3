From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg Cannot load libcuda.so.1
Date: Sun, 19 Jan 2020 15:35:03 +0000
Message-ID: <77834.c576016750@nixpkgs.nixlore.dev>
In-Reply-To: <77834@nixpkgs.nixlore.dev>
References: <77834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77834#issuecomment-576016750
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like ffmpeg doesn't look into `/run/opengl-driver(-32)/lib` - see pkgs/applications/misc/blender/default.nix and pkgs/applications/video/mpv/default.nix, you might want to do something similar here.
