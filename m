From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustracer: fails to compile
Date: Tue, 30 Jul 2019 05:14:58 +0000
Message-ID: <65554.c516265048@nixpkgs.nixlore.dev>
In-Reply-To: <65554@nixpkgs.nixlore.dev>
References: <65554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65554#issuecomment-516265048
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I looked into it recently, it seems like it just hasn't been touched in ages since it started requiring nightly rust - most derivations that depend on racer (like say rls) just pull it in via crates.io instead. I didn't bother to throw a pr together because it had a few tests that seemed to be failing, but if it helps: #65596
