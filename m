From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [RFC] nixpkgs/tests: create nixos-independent PoC tests
Date: Tue, 13 Mar 2018 18:26:27 +0000
Message-ID: <36842.rc174238450@nixpkgs.nixlore.dev>
In-Reply-To: <36842.patch.f65ac041b127@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev> <36842.patch.f65ac041b127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842#discussion_r174238450
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/tests/data/latex-file.tex b/tests/data/latex-file.tex
> @@ -0,0 +1,10 @@
> [...]
> +\begin{document}
> +
> +\LARGE
> +
> +Test LaTeX content
> +
> +\end{document}
> +

Sorting the tests into folders might be more sensible, since test data can normally not be shared;

```
tests/
  zathura-latex/
    latex-file.tex
    default.nix
```

Once there are hundreds of tests, this will help with naming files.
