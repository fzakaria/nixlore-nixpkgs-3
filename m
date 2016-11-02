From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] qutebrowser: fix wrapper
Date: Wed, 02 Nov 2016 15:56:10 +0000
Message-ID: <20095.c257908624@nixpkgs.nixlore.dev>
In-Reply-To: <20095@nixpkgs.nixlore.dev>
References: <20095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20095#issuecomment-257908624
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This `sed` was meant for the final Python script. Interesting that you have additional layer added. I'm not sure where does it come from -- either way, the fix would be to run `sed` on `...qutebrowser-wrapped-wrapped-wrapped` instead. Its purpose is to set right application name in `sys.argv[0]`.

P.S.: I'm on a previous nixos-unstable -- there are some bugs in the last release and I haven't had enough time to tackle them lately.
