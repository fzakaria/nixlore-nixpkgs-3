From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP] Switch to gcc 5
Date: Mon, 11 May 2015 14:19:24 +0000
Message-ID: <7807.c100922944@nixpkgs.nixlore.dev>
In-Reply-To: <7807@nixpkgs.nixlore.dev>
References: <7807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7807#issuecomment-100922944
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Libstdc++ may be dual-ABI, but that doesn't apply to other packages. So if you have a package that requires GCC 4, you need to build a separate copy of every C++ dependency (like Boost) with the old ABI.
