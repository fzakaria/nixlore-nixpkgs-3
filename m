From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposal: Set HOME enviroment variable to current build directory in build phases
Date: Thu, 28 May 2015 12:56:38 +0000
Message-ID: <8037.c106301156@nixpkgs.nixlore.dev>
In-Reply-To: <8037@nixpkgs.nixlore.dev>
References: <8037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8037#issuecomment-106301156
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I see. Great point. In that case, how about we set it to `$TMPDIR` or generate another temporary directory and point it there. That way we don't even have to worry about those tools corrupting the source code. We know that after the build, anything written there will be thrown away.
