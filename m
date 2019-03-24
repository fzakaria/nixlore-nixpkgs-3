From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc/python: cleanup examples, references
Date: Sun, 24 Mar 2019 09:05:13 +0000
Message-ID: <58160.rc268424207@nixpkgs.nixlore.dev>
In-Reply-To: <58160.rc268386695@nixpkgs.nixlore.dev>
References: <58160@nixpkgs.nixlore.dev> <58160.rc268386695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58160#discussion_r268424207
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -280,30 +280,29 @@ order to build [`datashape`](https://github.com/blaze/datashape).
>  ```nix
>  { # ...

Note that the actual description above this doesn't fully reflect our situation
```
Our example, `toolz`, does not have any dependencies on other Python packages or
system libraries. According to the manual, `buildPythonPackage` uses the
arguments `buildInputs` and `propagatedBuildInputs` to specify dependencies. If
something is exclusively a build-time dependency, then the dependency should be
included as a `buildInput`, but if it is (also) a runtime dependency, then it
should be added to `propagatedBuildInputs`.
```
