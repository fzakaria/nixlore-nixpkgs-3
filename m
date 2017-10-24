From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] documentation: cross-compilation - partial rewrite
Date: Tue, 24 Oct 2017 22:41:57 +0000
Message-ID: <29418.rc146712619@nixpkgs.nixlore.dev>
In-Reply-To: <29418.patch.467d22c15b58@nixpkgs.nixlore.dev>
References: <29418@nixpkgs.nixlore.dev> <29418.patch.467d22c15b58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29418#discussion_r146712619
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/cross-compilation.xml b/doc/cross-compilation.xml
> @@ -155,14 +158,21 @@
> [...]
> +      A runtime dependency between 2 packages implies that between them both the host and target platforms match.
> +      This is directly implied by the meaning of "host platform" and "runtime dependency":
> +      The package dependency exists while both packages are runnign on a single host platform.
> +    </para>
> +    <para>
> +      A build time dependency, however, implies a shift in platforms between the depending package and the depended-on package.
> +      The meaning of a build time dependency is that to build the depending package we need to be able to run the depended-on's package.
> +      The depending package's build platform is thus reflected in the depended-on package's host platform.

"is thus reflected" -> "is". They are exactly equal.
