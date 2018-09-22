From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Gradle-based applications
Date: Sat, 22 Sep 2018 21:21:26 +0000
Message-ID: <17342.c423774321@nixpkgs.nixlore.dev>
In-Reply-To: <17342@nixpkgs.nixlore.dev>
References: <17342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17342#issuecomment-423774321
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So there's a couple of approaches we can take with this.

We could write a `gradle2nix` tool which simply outputs the set of artifacts including URLs and hashes. I've started on a plugin that can be applied from an init script, and it can successfully dump artifact information (groupId, artifactId, version, url, sha256) from a Gradle configuration. However, this is only easily doable for Maven repositories; dumping artifacts fetched from Ivy repositories require using internal APIs which undergo lots of churn. This comes down to the fact that Ivy repos do not expose their `artifactPatterns`, `ivyPatterns`, and `m2compatible` fields, which is easily worked around but makes me uneasy.

Another issue with a Gradle plugin solution is that Gradle does not expose any information about dependency resolution, at least not without extreme hacking. The naive implementation, then, would provide a set of source URLs for each artifact, as we have no way of knowing which repository Gradle actually fetched an artifact from without using internal APIs. This is all doable, but ugly. Note that the `gradle-offline-dependencies-plugin` linked earlier uses said internal APIs only to fetch artifacts into a local repository, and still must use internal APIs to do so (and broke in 4.9); it does not attempt to determine the source URLs/patterns for repositories or artifacts.

So I've used another approach recently in https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/jd-gui/default.nix, which uses Gradle itself to fetch dependencies, then copies those dependencies from its cache into an offline Maven repository. The entire repository is hashed. This was actually pulled from the [mucommander](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/mucommander/default.nix) derivation which applied this hack a long time ago to package an application built with Gradle.

This approach is far from pure, however, as it cannot be used with sandboxing. So I propose creating a `fetchGradleDependencies` function which can be used in a `srcs` attribute, and a `buildGradlePackage` function which wraps `mkDerivation` and appends a `fetchGradleDependencies` call to `buildInputs`. This *should* let us fetch and create the offline repository in sandbox builds.
