From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: repackage in an FHS environment
Date: Sun, 31 Jul 2016 12:36:47 +0000
Message-ID: <16752.c236427683@nixpkgs.nixlore.dev>
In-Reply-To: <16752@nixpkgs.nixlore.dev>
References: <16752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16752#issuecomment-236427683
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phunehehe: If it was me doing the change I would have kept the attribute name `idea.android-studio` (no breakage or churn, and it's still an IDEA based IDE) and defaulted to openjdk. I don't think it scales very well to add -oraclejdk packages, so I'd rather let users override the package to provide their desired java implementation, or add `config.android-studio.jdk` nixpkgs option.

But I'm OK with merging as is. I often become overly focused on details, trying not to let it take over :-)
