From: "roastiek" <roastiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch/test issue with GNOME
Date: Tue, 07 Nov 2017 07:39:37 +0000
Message-ID: <21439.c342400101@nixpkgs.nixlore.dev>
In-Reply-To: <21439@nixpkgs.nixlore.dev>
References: <21439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21439#issuecomment-342400101
X-GitHub-Login: roastiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ha, the main difference is whether GDM runs on wayland or xserver. Only wayland supports sharing `tty1` between getty and GDM. I have disabled wayland in GDM and got the same bad behavior on both NVIDIA and Intel drivers. (NVIDIA does not support wayland)
