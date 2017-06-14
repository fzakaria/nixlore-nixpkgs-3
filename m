From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Bugzilla
Date: Wed, 14 Jun 2017 12:01:29 +0000
Message-ID: <26546.c308409935@nixpkgs.nixlore.dev>
In-Reply-To: <26546@nixpkgs.nixlore.dev>
References: <26546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26546#issuecomment-308409935
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately many CPAN authors don't set correct meta information for the license but usually you can find it out by browsing the package a bit.

In particular
* For `AuthenRaidus` please set `artistic2` as license: https://st.aticpan.org/source/PORTAONE/Authen-Radius-0.26/LICENSE
* For `Chart` please set `[ artistic1 gpl1Plus ]` as license: https://metacpan.org/pod/distribution/Chart/Chart.pod#COPYRIGHT
* For `PatchReader` please set `artistic1` as license: https://github.com/tmannerm/PatchReader#readme
* And for `TemplateGD` please set `[ artistic1 gpl1Plus ]` as license: https://metacpan.org/pod/Template::Plugin::GD#COPYRIGHT

About squashing I personally prefer one commit per `init` but I have no strong feelings about it. I'm fine with having something like `perlPackages: init several packages` as the commit header and have individual lines in the commit message body, e.g., `EmailReply at 1.204`.
