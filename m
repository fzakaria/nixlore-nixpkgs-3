From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add intel-compute-runtime / Intel NEO driver stack
Date: Mon, 29 Jul 2019 08:28:31 +0000
Message-ID: <63705.c515897114@nixpkgs.nixlore.dev>
In-Reply-To: <63705@nixpkgs.nixlore.dev>
References: <63705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63705#issuecomment-515897114
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I think it would be better to add just the Intel libraries to libigdrcl.so's RUNPATH rather than use addOpenGLRunpath. It's cleaner, and avoids the impurity of /run/opengl-driver. Do you agree?

Yes. We only have `/run/opengl-driver` in order to switch between opengl driver without recompiling. Dependencies within a driver can be resolved straight away without this hack.
