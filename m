From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: we package waf, no reason to inline it
Date: Mon, 10 Apr 2017 10:39:14 +0000
Message-ID: <24790.c292913398@nixpkgs.nixlore.dev>
In-Reply-To: <24790@nixpkgs.nixlore.dev>
References: <24790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24790#issuecomment-292913398
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mpv is a special case.
It doesn't embed waf inside sources as the other softwares usually do, but it actively downloads and checksum-verifies a particular waf version instead.
Also, waf's original developer doesn't think waf is made to be a system-wide application to be packaged, as we traditionaly do with Autotools or CMake. His point of view is waf is a build script, included as part of the source code bundle of every particular project which uses it [1].

I think our approach is currently the best we can do in due respect to the original developers - mpv and waf (and nixpkgs of course :))

1 - https://groups.google.com/forum/#!msg/waf-users/iK01e_K_WfQ/6n7AVlthYXIJ (see the last lines, the answer to 4th point)
