From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: mirrors: http -> https, https before http, http before ftp
Date: Thu, 22 Nov 2018 13:26:34 +0000
Message-ID: <50560.c441030546@nixpkgs.nixlore.dev>
In-Reply-To: <50560@nixpkgs.nixlore.dev>
References: <50560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50560#issuecomment-441030546
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding `http -> https` it's worth noting that we are going to pass `--insecure` to curl anyway.
But:
* In the case of all SourceForge servers http:// redirects to https:// so we save an exchange by using https directly
* In the case of ftpmirror.gnu.org you just get redirected to a different mirror that will honor the protocol you requested in the first place. I _guess_ there is a similar number of mirrors available in each pool.
