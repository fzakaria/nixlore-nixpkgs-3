From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: generate MkIV caches
Date: Thu, 27 Sep 2018 17:39:30 +0000
Message-ID: <47426.c425180120@nixpkgs.nixlore.dev>
In-Reply-To: <47426@nixpkgs.nixlore.dev>
References: <47426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47426#issuecomment-425180120
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `which` you would also have to redirect stderr to suppress the error message from the logs.
`if which mtxrun >/dev/null 2>&1; then ...`

I prefer to use the `type` bash builtin (which doesn't need an extra package so keeps closure smaller, and needs less redirection): 

`if type -p mtxrun >/dev/null; `
