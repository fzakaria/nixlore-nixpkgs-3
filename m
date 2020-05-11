From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Rewrite python onboarding tutorials in manual
Date: Mon, 11 May 2020 17:42:22 +0000
Message-ID: <87450.rc423209661@nixpkgs.nixlore.dev>
In-Reply-To: <87450.patch.a9f3b3116652@nixpkgs.nixlore.dev>
References: <87450@nixpkgs.nixlore.dev> <87450.patch.a9f3b3116652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87450#discussion_r423209661
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -976,7 +1093,7 @@ example of such a situation is when `py.test` is used.
>  #### Common issues
>  
>  * Non-working tests can often be deselected. By default `buildPythonPackage`
> -  runs `python setup.py test`. Most python modules follows the standard test
> +  runs `python setup.py test`. Most Python modules follows the standard test
>    protocol where the pytest runner can be used instead. `py.test` supports a
>    `-k` parameter to ignore test methods or classes:

Additionally, I'd note that in some cases it's fine to set `doCheck` to `false` (e.g. if there are no tests or only impure tests), but in that case a comment with a rationale should be left above the `doCheck`-assignment.
