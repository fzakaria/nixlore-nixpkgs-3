From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: 2017 -> 2017-final
Date: Wed, 22 Aug 2018 12:40:11 +0000
Message-ID: <40826.c415017777@nixpkgs.nixlore.dev>
In-Reply-To: <40826@nixpkgs.nixlore.dev>
References: <40826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40826#issuecomment-415017777
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Main reason is that `TeX` builds fonts from font descriptions on-demand at runtime and caches them and some format data in `~/.texlive2017`, so it needs a writable location within the sandbox.

But there may be a bug here: some format data should already be generated in  `./share/texmf-var` within the `texlive.combined.scheme-xxx` package at buildtime, and if this is sufficient to compile a document nothing should be written to `~/.texlive2017` at runtime. 

However, `./share/texmf-var` is currently empty in the combined packages. I'll look into it because that is also relevant for texlive 2018 (#45432)
