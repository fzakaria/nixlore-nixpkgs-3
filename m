From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Raspberry-Pi stdenvLinux support
Date: Sun, 30 Dec 2012 13:07:38 +0000
Message-ID: <234.c11764352@nixpkgs.nixlore.dev>
In-Reply-To: <234@nixpkgs.nixlore.dev>
References: <234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234#issuecomment-11764352
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made the unpack-bootstrap-tools script patchelf the libstdc++ too, so it could find its ld.so. Although this made some programs start fine (configure tests), the programs crashed (gmp c++ tests). I'll revert those changes, and use bootstrap-tools with glibc 2.17.
