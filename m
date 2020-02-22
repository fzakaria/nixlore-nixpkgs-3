From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[wip]_wafHook:_don=E2=80=99t_depend_directly_on?= =?utf-8?q?_python?=
Date: Sat, 22 Feb 2020 13:00:34 +0000
Message-ID: <69310.c589953978@nixpkgs.nixlore.dev>
In-Reply-To: <69310@nixpkgs.nixlore.dev>
References: <69310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69310#issuecomment-589953978
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer: Slightly off topic but since the change anyways require mass rebuild: Have you considered also making `wafHook` optionally dependent on `waf` itself as well? The recommendation from the author is for waf to be shipped with the project so I guess that's the case for most packages. If that's indeed the case in Nixpkgs the default `wafHook` could be provided without `waf`. This would then reduce the impact of future `waf`package updates.
