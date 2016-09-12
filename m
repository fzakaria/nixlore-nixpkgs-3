From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Debug symbols not available despite following manual
Date: Mon, 12 Sep 2016 22:04:01 +0000
Message-ID: <18538.c246509681@nixpkgs.nixlore.dev>
In-Reply-To: <18538@nixpkgs.nixlore.dev>
References: <18538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18538#issuecomment-246509681
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is the same issue as https://github.com/NixOS/nixpkgs/issues/18530 -- libffi does not build debug symbols even though `environment.enableDebugInfo` is `true`.

The other part of the expression is responsible for separating debug info, but it does nothing if debug info is not built in the first place.
