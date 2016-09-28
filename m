From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-tools: New package
Date: Wed, 28 Sep 2016 07:42:46 +0000
Message-ID: <19020.c250095085@nixpkgs.nixlore.dev>
In-Reply-To: <19020@nixpkgs.nixlore.dev>
References: <19020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19020#issuecomment-250095085
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knedlsepp This package (this PR) relies on those tools being part of clang's output and only creates wrapper scripts around them. I agree that it would be nice to have a cleaner separation. However, as far as I understand, the build of the clang-tools and clang is tightly coupled. For instance, only some of these tools have their own tarball, but e.g. clang-format is actually part of clang's source tree.
