From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libX11 dev-dependency in intel-media-driver causes runtime problems
Date: Mon, 11 Nov 2019 20:03:23 +0000
Message-ID: <73236.c552592913@nixpkgs.nixlore.dev>
In-Reply-To: <73236@nixpkgs.nixlore.dev>
References: <73236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73236#issuecomment-552592913
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it is possible to use patchelf to extend the search path list so that dlopen calls succeed &ndash; ideally in `postFixup` phase, as "unused" components get auto-pruned by default (dynamic dlopen isn't detected).
