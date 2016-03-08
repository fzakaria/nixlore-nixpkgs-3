From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texFunctions.runLatex {} fails to invoke pdflatex
Date: Tue, 08 Mar 2016 10:46:00 +0000
Message-ID: <13732.c193720368@nixpkgs.nixlore.dev>
In-Reply-To: <13732@nixpkgs.nixlore.dev>
References: <13732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13732#issuecomment-193720368
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That did the trick! Thanks!

On Tue, Mar 8, 2016 at 10:37 AM, Vladimír Čunát notifications@github.com
wrote:

> Well, the new texlive is relatively granular – scheme-basic doesn't
> contain stuff like beamer. You can pass more packages like this:
> 
> runLaTeX {
>   texPackages = { inherit (texlive) beamer; };
>   # ...
> }
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/13732#issuecomment-193715372.
