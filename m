From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Java packages
Date: Wed, 16 Nov 2016 17:51:19 +0000
Message-ID: <20444.rc88291259@nixpkgs.nixlore.dev>
In-Reply-To: <20444.rc88186920@nixpkgs.nixlore.dev>
References: <20444@nixpkgs.nixlore.dev> <20444.rc88186920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20444#discussion_r88291259
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/java-modules/maven-minimal.nix b/pkgs/development/java-modules/maven-minimal.nix
> @@ -0,0 +1,147 @@
> [...]
> +      classworlds_1_1
> +      commonsCli_1_0
> +      commonsLang_2_1
> +      commonsLang3_3_1
> +      commonsLoggingApi_1_1
> +      findbugsJsr305_2_0_1
> +      googleCollections_1_0
> +      junit_3_8_1

strange, things like this could leads to https://en.wikipedia.org/wiki/Java_Classloader#JAR_hell and there are tools to work with it, like http://docs.jboss.org/tattletale/userguide/1.1/html/reports.html#multiplejarfiles
But it could be more an issue for maven itself than this derivation.
How did you generate the list of dependencies?
