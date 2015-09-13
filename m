From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation fault: bzflag and Red Eclipse fail to run on non-NixOS, likely Mesa version mismatch
Date: Sun, 13 Sep 2015 13:43:19 +0000
Message-ID: <9840.c139877560@nixpkgs.nixlore.dev>
In-Reply-To: <9840@nixpkgs.nixlore.dev>
References: <9840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9840#issuecomment-139877560
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joepie91 If you run `ldd libGL.so.1` (on the ATI libGL, with your host `ldd`), it will list all of libGL's dependencies and the _host_ libraries that fill them. Then, if you run `ldd redeclipse` (with Nix's `ldd` and the LD_LIBRARY_PATH set), every library in common with `ldd libGL.so.1` should come from the host system.
