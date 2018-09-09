From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Move to libglvnd for OpenGL
Date: Sun, 09 Sep 2018 15:02:09 +0000
Message-ID: <37369.c419721889@nixpkgs.nixlore.dev>
In-Reply-To: <37369@nixpkgs.nixlore.dev>
References: <37369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37369#issuecomment-419721889
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Static executables do not load dynamic libraries. Dynamically linked executables either load libraries from LD_LIBRARY_PATH environment variable or the rpath that is set in the executable (the latter one can be adjusted with [patchelf](https://nixos.org/patchelf.html))
