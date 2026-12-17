From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netboot: fix build
Date: Thu, 17 Dec 2026 07:29:03 +0000
Message-ID: <603137.c7798605816@nixpkgs.nixlore.dev>
In-Reply-To: <603137@nixpkgs.nixlore.dev>
References: <603137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603137#issuecomment-7798605816
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we could just split the argument list in two, one for actual package inputs and one for data, with `makeOverridable` on the second one.
That seems like the more principled fix that completely avoids this issue.
