From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OracleJDK: use fetchurl instead of requireFile
Date: Wed, 25 Feb 2015 11:02:33 +0000
Message-ID: <6557.c75942075@nixpkgs.nixlore.dev>
In-Reply-To: <6557@nixpkgs.nixlore.dev>
References: <6557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6557#issuecomment-75942075
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apart from the legal issue, I don't really like `curlOpts` because it breaks abstraction (it exposes the fact that fetchurl uses curl, which might change one day). It would be better if fetchurl took an argument containing a list/set of cookies, which would be curl-independent.
