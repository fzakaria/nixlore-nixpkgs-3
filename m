From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: python: fixing mistake in venv example
Date: Sun, 02 Feb 2020 10:14:26 +0000
Message-ID: <78953.rc373834318@nixpkgs.nixlore.dev>
In-Reply-To: <78953.rc373802558@nixpkgs.nixlore.dev>
References: <78953@nixpkgs.nixlore.dev> <78953.rc373802558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78953#discussion_r373834318
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1061,11 +1061,11 @@ in pkgs.mkShell rec {
>      pythonPackages.numpy
>      pythonPackages.requests
>  
> -    # the following packages are related to the dependencies of your python
> +    # The following packages exemplify dependencies of your python

Since it's rather hard to estimate how someone reads it, a suggestion would be helpful. Personally I don't think the sentence is confusing (I didn't write the original though, just tried minimally modifying it to avoid some confusion I've seen).

Would sth like

```
# The following packages exemplify dependencies of your python
# project.
# In this particular example the python modules listed in the
# hypothetical requirements.txt require the following packages
# to compile binary extensions.
```

be easier? It's at least shorter and imho does not lose much content (assuming the user understands what native dependencies for python packages are).
