From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containers: automatically use user namespaces on supporting systems
Date: Mon, 14 Jan 2019 14:09:39 +0000
Message-ID: <28425.c454016986@nixpkgs.nixlore.dev>
In-Reply-To: <28425@nixpkgs.nixlore.dev>
References: <28425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28425#issuecomment-454016986
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an old PR, and https://github.com/NixOS/nixpkgs/pull/35541 added a generic workaround (`extraFlags` option).

@evujumenuk if you still want to push this change, please add it as `containers.<name>.security.userNamespaces = false by default;` with a nice description, so newcomers do understand whether they want to enable this feature or not. We can't change defaults without extensive testing (only in critical situations. Is it critical?)
