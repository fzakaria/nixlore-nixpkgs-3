From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add intel-compute-runtime / Intel NEO driver stack
Date: Mon, 29 Jul 2019 08:19:24 +0000
Message-ID: <63705.c515893952@nixpkgs.nixlore.dev>
In-Reply-To: <63705@nixpkgs.nixlore.dev>
References: <63705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63705#issuecomment-515893952
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ambrop72 Thanks for explaining! Yes, the problem is that the intel runtime itself (`libigdrcl.so`) `dlopen`s the other Intel libraries. I did try using `addOpenGLRunpath $out/lib/*` before.. But I didn't realise there was another folder inside lib! `addOpenGLRunpath $out/lib/intel-opencl/libigdrcl.so` did the job.

However, I think it would be better to add just the Intel libraries to `libigdrcl.so`'s `RUNPATH` rather than use `addOpenGLRunpath`. It's cleaner, and avoids the impurity of `/run/opengl-driver`. Do you agree?
