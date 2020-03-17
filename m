From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: restore OpenCL support.
Date: Tue, 17 Mar 2020 13:10:37 +0000
Message-ID: <82729.c600062231@nixpkgs.nixlore.dev>
In-Reply-To: <82729@nixpkgs.nixlore.dev>
References: <82729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82729#issuecomment-600062231
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had trouble using a `mesa.opencl` output, because I got circular dependencies between the `drivers` and `opencl` output.  I think `libOpenCL.so` (which is big) *has* to live in `drivers`, because that is where `mesa.icd` must be in order to be accessible via `/run/opengl-driver/etc/OpenCL/mesa.icd`.  At least, addressing this is beyond my current skill set.

For the same reason, it's also a little tricky to debug, since the ICD loader only seems to pick up stuff in `/run/opengl-driver/etc/OpenCL`.
