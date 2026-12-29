From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mcp-nixos: Build is broken
Date: Tue, 29 Dec 2026 21:23:21 +0000
Message-ID: <607352.c8200317430@nixpkgs.nixlore.dev>
In-Reply-To: <607352@nixpkgs.nixlore.dev>
References: <607352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607352#issuecomment-8200317430
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproduces at c4761e97a7a1. Single failing test in python3.14-fastmcp-3.4.7 (1 failed, 5787 passed):

tests/server/auth/test_oauth_proxy_storage.py::TestOAuthProxyStorage::test_storage_data_structure
AssertionError: Left contains 1 more item: {'issuer': None}

Related PRs: #563493 (fastmcp 3.4.7 -> 4.0.10) and #602602 (mcp-nixos 3.0.2 -> 3.1.2, blocked on #563493). Upstream also has fastmcp v3.4.18 if 3.x stays around.
