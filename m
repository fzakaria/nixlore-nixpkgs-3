From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Wed, 07 Oct 2015 14:15:07 +0000
Message-ID: <9415.c146207514@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-146207514
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `LD_LIBRARY_PATH=~/.nix_libs` is slightly dangerous with having standard libs in there (libz in particular). It means that all nix-installed stuff will use that libz instead of the one they were compiled against. But if the list is very small, it might cause no problems (and it's rather easy to set up).
- DRI drivers are located by libGL &ndash; I'm not sure how distros typically configure libGL's search path; it might even differ.
- For inspecting (broken dynamic) linkage it seems easiest to run `ldd` on the executables or libraries, but it won't show _dlopen_ed libs and some programs do use that to open libGL.
- There are also some other libs taken from that path, e.g. `libvdpau_*.so`. (I don't remember how libva works ATM.)
