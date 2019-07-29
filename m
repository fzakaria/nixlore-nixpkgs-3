From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add intel-compute-runtime / Intel NEO driver stack
Date: Mon, 29 Jul 2019 08:55:29 +0000
Message-ID: <63705.c515906456@nixpkgs.nixlore.dev>
In-Reply-To: <63705@nixpkgs.nixlore.dev>
References: <63705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63705#issuecomment-515906456
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ambrop72 Thanks for explaining! Yes, the problem is that the intel runtime itself (`libigdrcl.so`) `dlopen`s the other Intel libraries. I did try using `addOpenGLRunpath $out/lib/*` before.. But I didn't realise there was another folder inside lib! `addOpenGLRunpath $out/lib/intel-opencl/libigdrcl.so` did the job.
> 
> However, I think it would be better to add just the Intel libraries to `libigdrcl.so`'s `RUNPATH` rather than use `addOpenGLRunpath`. It's cleaner, and avoids the impurity of `/run/opengl-driver`. Do you agree?

Yes, just add appropriate absolute `RUNPATH` to the libraries so that they find their internal dependencies. I actually ran into the same problem with the NVidia driver when I was getting rid of the `LD_LIBRARY_PATH`, it worked only because the internal libraries happened to be found via `LD_LIBRARY_PATH`.
