From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive-new: build of trivial packageset fails
Date: Tue, 08 Mar 2016 22:36:20 +0000
Message-ID: <13764.c194000301@nixpkgs.nixlore.dev>
In-Reply-To: <13764@nixpkgs.nixlore.dev>
References: <13764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13764#issuecomment-194000301
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is possible to override the dependency information manually, and we have a couple of adjustments in there already. CTAN doesn't provide any dependency information, I think. It's TeX Live where I took the information and the packages themselves. (And IIRC Fedora's srpm has some magic code that tries to detect the dependencies.)

To kill the problem that most packages depend on some of the core ones, I recommend in the user docs to always include one of the schemes, e.g. `scheme-basic`; that's what upstream TeX Live does anyway.
