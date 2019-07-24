From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_weechat-matrix-bridge:_fails_to_load_with_=E2=80=9Cundefine?= =?utf-8?q?d_symbol:_lua=5Fobjlen=E2=80=9D?=
Date: Wed, 24 Jul 2019 18:30:43 +0000
Message-ID: <65271.c514747641@nixpkgs.nixlore.dev>
In-Reply-To: <65271@nixpkgs.nixlore.dev>
References: <65271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65271#issuecomment-514747641
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I can reproduce the bug on master (f99063f6a1c2ee14794c3d79d51a7d3a497bee83), however it appears to work fine on `release-19.03`, so you might want to use the `weechatScripts.weechat-matrix-bridge` from 19.03 as a temporary workaround.

Two additional things to note:

* The package doesn't support encryption of new Matrix rooms which is why I hardly use this anymore. I'm actually thinking about removing this entirely and look for alternatives in case they don't get to implement this.

* On `master` some internal stuff for the lua packages changed (including the `cjson` package for lua), I'm pretty certain that it's somehow related to this change, will try to investigate and provide a fix :)
