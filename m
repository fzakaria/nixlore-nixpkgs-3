From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cups and SANE backend for samsung printer/scanner m2070w
Date: Sat, 01 Sep 2018 08:36:56 +0000
Message-ID: <27995.c417843169@nixpkgs.nixlore.dev>
In-Reply-To: <27995@nixpkgs.nixlore.dev>
References: <27995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27995#issuecomment-417843169
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pasqui23 <notifications@github.com> writes:
> According to http://www.bchemnet.com/suldr/forum/index.php?topic=260.0
> the problem is libsane-smfp.so.1.0.1 needing
> /opt/samsung/scanner/share/oem.conf in the exact path

i have replaced /opt with /etc and defined used module with
environment.etc with link to the expected files

this works but requires nixos module

is there a way to specify directly in package, which /etc files and
directories should be installed together with the package, without
having to use nixos module just for environment.etc?
