From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] urjtag: path fixes, more useflags, and enabled features
Date: Thu, 17 Sep 2015 19:50:32 +0000
Message-ID: <9742.c141206396@nixpkgs.nixlore.dev>
In-Reply-To: <9742@nixpkgs.nixlore.dev>
References: <9742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9742#issuecomment-141206396
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some comments:
- I'd prefer it if you split the "bugfix" part from the "new features" part of this commit. (Each commit should do one logical thing.)
- This might be a personal thing, but I generally prefer as few *Support flags as possible (makes the expression more concise). Autotools often auto-detect build inputs, so you can probably just pass "readline" and it'll do the right thing (no need for --{enable,disable}-readline). If you want to disable readline, pass "readline = null;" to the expression. I mean, you can have "use flag"-like behaviour by simply manipulating build inputs.
