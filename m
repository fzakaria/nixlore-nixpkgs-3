From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: darwin compatibility
Date: Fri, 06 May 2016 20:11:33 +0000
Message-ID: <14749.c217546430@nixpkgs.nixlore.dev>
In-Reply-To: <14749@nixpkgs.nixlore.dev>
References: <14749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14749#issuecomment-217546430
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @viric, I know the patch looks gnarly, but almost all of it (the `postConfigure` step) is adding a system library to the link command for various tests. Specifically, the tests don't compile if they don't link with a proper CoreFoundation.framework, rather than the very limited CF contained in nixpkgs.

The key part functionality-wise is the branch in `buildInputs` to properly support darwin. If you'd prefer, it might be possible to skip building the tests altogether to avoid all that `sed` stuff, or they could be moved into a patch file.
