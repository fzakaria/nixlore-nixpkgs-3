From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.gradio
Date: Fri, 25 Dec 2026 21:11:55 +0000
Message-ID: <607331.c8076534218@nixpkgs.nixlore.dev>
In-Reply-To: <607331@nixpkgs.nixlore.dev>
References: <607331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607331#issuecomment-8076534218
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't propagate mcp_1 in python3Packages, because that would break the global consistency requirements of the python package set. I'm kinda blocked untill gradio upstream adds support for mcp v2.

In the meanwhile, consider `gradio.override { mcp = mcp_1; }`
