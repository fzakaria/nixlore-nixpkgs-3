From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Asymptote runtime problem in "three" module
Date: Thu, 02 Nov 2017 16:20:20 +0000
Message-ID: <31097.c341476202@nixpkgs.nixlore.dev>
In-Reply-To: <31097@nixpkgs.nixlore.dev>
References: <31097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31097#issuecomment-341476202
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, right, the opengl-driver contents above seems OK, but `--pure` shell removes all variables, including `LD_LIBRARY_PATH`.  That makes the difference between our two errors, so "just" the `FBConfig` line remains...
