From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgpool: 3.4.14 -> 4.0.5
Date: Tue, 06 Aug 2019 19:18:49 +0000
Message-ID: <66224.c518806886@nixpkgs.nixlore.dev>
In-Reply-To: <66224@nixpkgs.nixlore.dev>
References: <66224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66224#issuecomment-518806886
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for patch itself - wouldn't it be more safe to use absolute path only if `pool_config->pool_passwd` starts with `/`, and resolve relative in other cases? 

In general, we avoid patches which change logic too much, and this change requires package documentation changes. This restriction can be lifted if patch is submitted upstream.
