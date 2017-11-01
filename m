From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libEGL.so.1: undefined reference to `wl_proxy_*`
Date: Wed, 01 Nov 2017 10:11:35 +0000
Message-ID: <16779.c341061913@nixpkgs.nixlore.dev>
In-Reply-To: <16779@nixpkgs.nixlore.dev>
References: <16779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16779#issuecomment-341061913
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, we haven't sorted this out, really.  The impurity hits us here, due to the fact that we *want* to load two *arbitrary* closures into a single process.  For now I see no easy solution, except to avoid mixing "too different" versions for lib*GL* runtime dependencies.
