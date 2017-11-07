From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fix praw
Date: Tue, 07 Nov 2017 19:07:05 +0000
Message-ID: <31355.c342588263@nixpkgs.nixlore.dev>
In-Reply-To: <31355@nixpkgs.nixlore.dev>
References: <31355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31355#issuecomment-342588263
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I agree that my proposal is not ideal and may be scrapped. I just want to note that the name (`pname`) and version are attributes of the final package (because they are visible to users in `nix-env -qa` and `nox`) *and* they are parameters of the source (when the source server is hosting multiple packages with a predictable scheme of mapping names and versions to URLs, such as GitHub, SourceForge and PyPI; otherwise the version is the only parameter). Now, @Mic92 is asking if we may inherit from `src` not only `version` but also `pname`: this will remove the need to provide `pname` in two places (`attrs` and `src`). I've proposed another way to achieve the same that is even shorter.

We may conceptualize that the name really is an attribute of the package and version really is an attribute of the source, and this is why they are defined in different places (`attrs.pname` and `src.version`). I'd prefer a more flat approach where we don't care about this distinction and don't provide the same attributes in two sets (inheriting from one into another), but I am not sure how to express this best in Nix. (`buildPythonPackage` could have been a reasonable implementation of this flat approach for the most of Python packages if we decided that `buildPythonPackage` by default implies `fetchPypi`, but I recognize that it is not ideal to entirely omit `fetchPypi` from the definition of the package.)
