From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix pkgs.biber on Darwin
Date: Thu, 11 Apr 2019 16:49:29 +0000
Message-ID: <35477.c482196455@nixpkgs.nixlore.dev>
In-Reply-To: <35477@nixpkgs.nixlore.dev>
References: <35477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35477#issuecomment-482196455
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Making a copy of a builder for just a single package is not an optimal solution from the maintenance perspective. Ideally, the workaround would just override the phases or pre/post hooks of the `biber` derivation. If you really need to do something with the builder, you need to modify that common builder and not make a new one with a small modification.
