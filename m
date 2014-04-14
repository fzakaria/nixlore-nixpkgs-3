From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Switch stdenv to GCC 4.8.0.
Date: Mon, 14 Apr 2014 16:33:08 +0000
Message-ID: <445.c40387841@nixpkgs.nixlore.dev>
In-Reply-To: <445@nixpkgs.nixlore.dev>
References: <445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445#issuecomment-40387841
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that caching was meant to be an important point in this discussion. Anyway, my view is below.

Ccache-like caching IMO doesn't really need binary repeatability, and current "semantic" repeatability of gcc is enough for it (i.e. the generated code does the same thing and has the same ABI). PGO by definition must not affect any of these properties.

BTW, I think we can do similar "memoization" much better than ccache (certainly more efficient), because we have much better than usual control on what are the inputs of each compilation command (most of the inputs will be on immutable paths, etc.).
