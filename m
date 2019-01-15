From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: add pam_nologin.so by default
Date: Tue, 15 Jan 2019 16:04:34 +0000
Message-ID: <53989.c454447081@nixpkgs.nixlore.dev>
In-Reply-To: <53989@nixpkgs.nixlore.dev>
References: <53989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53989#issuecomment-454447081
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote this because I was having trouble merging the default PAM config with small custom config. It appears one can do lib.mkDefault for merging, so I have a local workaround now. But I'm having trouble combining mkBefore with mkDefault, so I'm not confident my workaround is a good one, seeing as pam_nologin should be placed early in the config (not something to submit in a PR).

"man pam_nologin" says "all login methods should be secured by it". I initially thought that meant all PAM services, but apparently there are non-login services. Evidence: I see /etc/pam.d/user{add,del,mod} and Ubuntu doesn't put pam_nologin.so in their common-auth.

I'm a PAM newbie, obviously :-)
