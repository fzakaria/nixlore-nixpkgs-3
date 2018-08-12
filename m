From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make it possible to override VSCode version
Date: Sun, 12 Aug 2018 12:19:35 +0000
Message-ID: <44897.c412339082@nixpkgs.nixlore.dev>
In-Reply-To: <44897@nixpkgs.nixlore.dev>
References: <44897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44897#issuecomment-412339082
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matklad I understand your reasoning and motivation now. Here's my concern, which you already summarized (and maybe you can reuse that or link the discussion and I'll add it myself:)

If we were to add a section on overriding package versions in the nixpkgs manual (which we really ought to,) your changes would imply that it would sound like the following:

"Check if the package accepts version and sha256 attributes. If so, use pkg.override. Otherwise, use pkg.overrideAttrs and override the src attribute"

I'm not a fan of this conditional. I think it should be a uniform process.
