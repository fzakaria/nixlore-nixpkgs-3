From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes for gnupg agent module
Date: Mon, 17 Jul 2017 16:49:06 +0000
Message-ID: <26888.c315811721@nixpkgs.nixlore.dev>
In-Reply-To: <26888@nixpkgs.nixlore.dev>
References: <26888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26888#issuecomment-315811721
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverted the `interactiveShellInit` in b8d92a7 as that caused software using the gpg-agent, started from dmenu, to stop working correctly. (virt-manager using the ssh keys)
That is now fixed.
