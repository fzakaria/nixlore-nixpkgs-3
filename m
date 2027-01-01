From: "hugolgst" <hugolgst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkl: 0.32.2 -> 0.33.2
Date: Fri, 01 Jan 2027 15:22:43 +0000
Message-ID: <589352.rc5117291693@nixpkgs.nixlore.dev>
In-Reply-To: <589352.rc5117284093@nixpkgs.nixlore.dev>
References: <589352@nixpkgs.nixlore.dev> <589352.rc5117284093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589352#discussion_r5117291693
X-GitHub-Login: hugolgst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101152243.VY48pERQ7967Dt4gFrIUr7Lsw6LR_7k_Ckf1eENyIGA@z>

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

i reckon this could result in smaller bin
