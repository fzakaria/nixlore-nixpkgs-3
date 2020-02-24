From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[wip]_wafHook:_don=E2=80=99t_depend_directly_on?= =?utf-8?q?_python?=
Date: Mon, 24 Feb 2020 15:13:36 +0000
Message-ID: <69310.c590371273@nixpkgs.nixlore.dev>
In-Reply-To: <69310@nixpkgs.nixlore.dev>
References: <69310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69310#issuecomment-590371273
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xbreak has a point here, all waf project I know embed their own waf. If we don't consider waf as a  library, making it optional from the hook forces the user to set a python version. It's a convolutad way of doing the equivalent of python3Packages.wafHook but less hackish than the current one.
