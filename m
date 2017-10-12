From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] translate-toolkit: Init at 2.2.5
Date: Thu, 12 Oct 2017 11:13:31 +0000
Message-ID: <30307.rc144258734@nixpkgs.nixlore.dev>
In-Reply-To: <30307@nixpkgs.nixlore.dev>
References: <30307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30307#discussion_r144258734
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/translate-toolkit/default.nix b/pkgs/tools/misc/translate-toolkit/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = version;
> +    sha256 = "05mh5h92w4h4899javn6grf5plbc9s6s968l7b77s912v8rsjy1r";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [
> +    six diff-match-patch lxml python-Levenshtein chardet pycountry
> +  ];
> +  checkInputs = with python3Packages; [ pytest ];

This would make building against `python2` impossible. Please move all libraries into the header and remove the `python3Packages`.

```
{ stdenv, fetchFromGitHub, python3Packages, makeWrapper, six, diff-match-patch, ... }:
```
