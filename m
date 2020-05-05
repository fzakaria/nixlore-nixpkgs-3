From: "wagnerf42" <wagnerf42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Legacy nvidia driver 340 fails to compile with recent linux kernel 5.4
Date: Tue, 05 May 2020 14:07:53 +0000
Message-ID: <83492.c624077576@nixpkgs.nixlore.dev>
In-Reply-To: <83492@nixpkgs.nixlore.dev>
References: <83492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83492#issuecomment-624077576
X-GitHub-Login: wagnerf42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi,

so I've got the exact same problem.
using 430.108 it compiles and all kernel modules get nicely loaded.

no error message anywhere.

however, if I strace glxinfo I see it opens the ligGL.so.1 from
/nix/store/69hgxhjwa3q7izf4zki8bq54i4n0822n-libGL-1.2.0/lib/libGL.so.1
which is in fact in /nix/store/v52v16f9rj2x42zs0l4940ak0dm4x5x3-libglvnd-1.2.0/lib

I'm no opengl expert but is it ok that we use libglvnd while the nix file has a
              useGLVND = false; ??

I tried setting it to true but it won't compile due to missing json files.
