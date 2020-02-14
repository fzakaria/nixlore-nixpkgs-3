From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 3.0.2 -> 3.1.0
Date: Fri, 14 Feb 2020 05:06:53 +0000
Message-ID: <79941.c586100219@nixpkgs.nixlore.dev>
In-Reply-To: <79941@nixpkgs.nixlore.dev>
References: <79941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79941#issuecomment-586100219
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure was introduced by https://github.com/fish-shell/fish-shell/commit/fc0c39b6fdb685ee64121ad58aa68194b3b35588, which removed an import of `<sys/sysctl.h>`, which was indirectly importing `<sys/time.h>`.
