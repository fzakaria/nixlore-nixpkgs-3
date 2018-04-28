From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat: Add plugin to config only if it is used
Date: Sat, 28 Apr 2018 13:46:49 +0000
Message-ID: <37622.c385177125@nixpkgs.nixlore.dev>
In-Reply-To: <37622@nixpkgs.nixlore.dev>
References: <37622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37622#issuecomment-385177125
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: overall but this could be done a lot more simply using `lib.intersectAttrs enabledPlugins {python = …; perl = …;}` rather than the chain of `optionalAttrs {…} //`.
