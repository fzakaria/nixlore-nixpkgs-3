From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CUDA kernel/userspace interface issue due to cuda.so.1
Date: Thu, 03 Dec 2015 17:07:34 +0000
Message-ID: <11390.c161718093@nixpkgs.nixlore.dev>
In-Reply-To: <11390@nixpkgs.nixlore.dev>
References: <11390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11390#issuecomment-161718093
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, on NixOS we have `$LD_LIBRARY_PATH` containing `/run/opengl-driver/lib/` and there the OS puts also `libcuda.so*` if nvidia driver is selected. However, when installed on an arbitrary linux machine, nix can't in general know where system drivers are, I believe. We put also some other libs on that path, e.g. `libGL*`, `libvdpau_*`, ... It's up to the user to set such things up, but sometimes it's non-trivial due to dependencies of those libraries not being in hard-coded paths, as discussed e.g. in #9415.
