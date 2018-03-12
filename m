From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: add script infrastructure & convert script
Date: Mon, 12 Mar 2018 20:43:16 +0000
Message-ID: <14040.c372455753@nixpkgs.nixlore.dev>
In-Reply-To: <14040@nixpkgs.nixlore.dev>
References: <14040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14040#issuecomment-372455753
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Problem is that C plugins depend on (lib)mpv and thus a circular dependency arises. Is it necessary to extract libmpv into a separate derivation?

Hm, this seems to be the point where the scripts should create a wrapper derivation instead of change the mpv build, like chromium does it.
