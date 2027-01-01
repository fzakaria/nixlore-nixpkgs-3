From: "hugolgst" <hugolgst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkl: 0.32.2 -> 0.33.2
Date: Fri, 01 Jan 2027 15:20:47 +0000
Message-ID: <589352.rc5117284093@nixpkgs.nixlore.dev>
In-Reply-To: <589352.patch.0b669be85b41@nixpkgs.nixlore.dev>
References: <589352@nixpkgs.nixlore.dev> <589352.patch.0b669be85b41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589352#discussion_r5117284093
X-GitHub-Login: hugolgst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101152047.M9tvhKhezv8uDzOD9H0-8XX7zoBuPKNto9a7CMcFFSE@z>

> diff --git a/pkgs/by-name/pk/pkl/update-deps.gradle b/pkgs/by-name/pk/pkl/update-deps.gradle
> @@ -0,0 +1,24 @@
> [...]
> +
> +// Only used by Nix's dependency collector, not by the package build.
> +gradle.projectsEvaluated {
> +    rootProject.allprojects {
> +        // Neither artifact is used by the JVM CLI, and both are unavailable
> +        // from the repositories configured by upstream.
> +        configurations.matching {
> +            it.name in ['muslSourcesTarball', 'shadowR8']

```suggestion
            it.name in [
                'openJdkSourcesTarball',
                'graalSourcesTarball',
                'muslSourcesTarball',
                'zlibSourcesTarball',
                'shadowR8',
            ]
```
