From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Mon, 01 Feb 2016 12:50:05 +0000
Message-ID: <7701.c177957350@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-177957350
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why isn't static in dev?

Static libs are rarely used in our nixpkgs and they [cause problems](https://github.com/NixOS/nixpkgs/issues/12085), so I typically put them separate. It even makes more sense to build them in separate derivations for larger cases, as even *.o files typically can't be reused between static and dynamic libraries due to needing different compilation options (such as PIC).

> Why not replace bin with out and simply distribute the binaries and the library together?

It's often the case that packages only depend on the library and they don't need the CLI wrapper. (Both in general and for bzip2.)
