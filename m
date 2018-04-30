From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notary: fix build
Date: Mon, 30 Apr 2018 08:23:55 +0000
Message-ID: <39684.c385337726@nixpkgs.nixlore.dev>
In-Reply-To: <39684@nixpkgs.nixlore.dev>
References: <39684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39684#issuecomment-385337726
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji thanks for your feedback - I fixed the problem!
`buildGoPackage` doesn't use the Makefile, but automatically detects `go` packages that will be built manually, so the original idea with `makeFlags` and `buildTargets` was simply wrong - sorry!
