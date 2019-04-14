From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No manpage for weechat
Date: Sun, 14 Apr 2019 00:02:10 +0000
Message-ID: <59300.c482901783@nixpkgs.nixlore.dev>
In-Reply-To: <59300@nixpkgs.nixlore.dev>
References: <59300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59300#issuecomment-482901783
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `weechat` expression itself contains a `man` output, however `pkgs.weechat` is a wrapper which doesn't load this. I'm not sure yet how to add the output to `buildEnv` (I assume we want segregated outputs here as well), but I'll probably provide a fix for this tomorrow.

A possible workaround for this is to install `weechat-unwrapped.man`.
