From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shells-environment: fix binsh activation leaving stale /.bin.tmp directory
Date: Fri, 18 Dec 2026 10:51:35 +0000
Message-ID: <603960.c7838191191@nixpkgs.nixlore.dev>
In-Reply-To: <603960@nixpkgs.nixlore.dev>
References: <603960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603960#issuecomment-7838191191
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This fix might break existing configurations that expect / rely on extra paths in `/bin` (e.g. via [`security.ipa`](https://github.com/NixOS/nixpkgs/blob/23bf3288d87fd6d46b0f2ef6e7050b770839f5d6/nixos/modules/security/ipa.nix#L149-L163)).

I think this needs a separate fix where we change the destination to /usr/bin
