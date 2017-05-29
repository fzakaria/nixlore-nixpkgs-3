From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow: Don't change the rpath to point to gcc4.9
Date: Mon, 29 May 2017 21:47:34 +0000
Message-ID: <26213.c304735234@nixpkgs.nixlore.dev>
In-Reply-To: <26213@nixpkgs.nixlore.dev>
References: <26213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26213#issuecomment-304735234
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cuda's nvcc is tied to specific gcc versions (at least it was, maybe it's no longer?), that's why we needed to pass through a specific gcc library.

Edit: See table here: http://docs.nvidia.com/cuda/cuda-installation-guide-linux/index.html#axzz3x7mwvZrG
