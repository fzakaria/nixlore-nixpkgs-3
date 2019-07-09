From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: prevent impure use of system Python
Date: Tue, 09 Jul 2019 23:43:33 +0000
Message-ID: <64262.c509850300@nixpkgs.nixlore.dev>
In-Reply-To: <64262@nixpkgs.nixlore.dev>
References: <64262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64262#issuecomment-509850300
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah of course, I missed that our cmake wrapper is actuall smart enough to do this :sweat_smile:  

> So, in principle, everything should be fine as long as we have all necessary dependencies in buildInputs.

But with `pythonSupport = true` (default for `weechat-unwrapped`), `python` is already a build input when compiling weechat, right? (`python` is a build input for the python plugin of weechat and all plugin's build inputs are used during the build, the plugin simply lands in a different output path).
