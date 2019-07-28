From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add intel-compute-runtime / Intel NEO driver stack
Date: Sun, 28 Jul 2019 14:15:51 +0000
Message-ID: <63705.c515766413@nixpkgs.nixlore.dev>
In-Reply-To: <63705@nixpkgs.nixlore.dev>
References: <63705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63705#issuecomment-515766413
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gloaming Yes we got rid of `LD_LIBRARY_PATH`. If an application needs to load vendor-specific libraries from there (as opposed to using standard APIs like OpenGL, Vulkan, OpenCL), it needs to use `addOpenGLRunpath`. Any application that `dlopen`s some library needs suitable `RUNPATH` (or a wrapper setting `LD_LIBRARY_PATH`), and these driver libraries should not be special.
