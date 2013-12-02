From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] grsecurity improvements
Date: Mon, 02 Dec 2013 18:24:32 +0000
Message-ID: <1187.c29643430@nixpkgs.nixlore.dev>
In-Reply-To: <1187@nixpkgs.nixlore.dev>
References: <1187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1187#issuecomment-29643430
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bootstrap-tools inclusion: I haven't investigated deeper, but I think we won't need that (apart from the fact that bootstrapping on PaX-enabled systems doesn't seem a priority). It should be enough to mark the needed files from bootstrap-tools by paxctl (i.e. update gcc in bootstrap-utils). Then this version of gcc can be used to build paxctl and use it in the bootstrapping process. I would also think that there is a catch in compiling gcc on PaX-enabled kernel -- maybe it will be necessary to mark files **during** the build process.
