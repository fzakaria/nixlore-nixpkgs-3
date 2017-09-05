From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nginx_service:_enable_websocket_proxy_support_w?= =?utf-8?q?ith_recommendedProxySe=E2=80=A6?=
Date: Tue, 05 Sep 2017 19:51:27 +0000
Message-ID: <28981.c327284166@nixpkgs.nixlore.dev>
In-Reply-To: <28981@nixpkgs.nixlore.dev>
References: <28981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28981#issuecomment-327284166
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it really make sense to enable Websockets for every request? No webserver or proxy does this by default and the install instructions of most web applications restrict websocket configurations to specific request paths. I'll investigate some more before deciding to merging this.

We have [this commit](https://github.com/NixOS/nixpkgs/commit/65c2203ffcedcf4817c590fe82c213dd45602d47) in our fork which would  be an alternative if passing the Upgrade header by default isn't safe.
