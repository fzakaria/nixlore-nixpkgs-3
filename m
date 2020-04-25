From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.03] nvidia-docker: failure to find libnvidia-ml.so on LD_LIBRARY_PATH
Date: Sat, 25 Apr 2020 01:56:05 +0000
Message-ID: <83713.c619301741@nixpkgs.nixlore.dev>
In-Reply-To: <83713@nixpkgs.nixlore.dev>
References: <83713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83713#issuecomment-619301741
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please try this libnvc-container upgrade as a workaround: https://github.com/averelld/nixpkgs/commit/f295c707f04002b066a92a02ac46af2b75ab8c64
I believe this is an upstream bug/incompatibility also in other distros, which was fixed in the meantime, but I can't find the proper issue at the moment.
The real fix (moving to the new container toolkit) would be a bit more work, especially if we have to keep the actual "nvidia-docker" binary for backwards compatibility.
