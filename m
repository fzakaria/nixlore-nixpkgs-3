From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Java packages
Date: Wed, 16 Nov 2016 18:28:28 +0000
Message-ID: <20444.rc88298881@nixpkgs.nixlore.dev>
In-Reply-To: <20444.rc88186920@nixpkgs.nixlore.dev>
References: <20444@nixpkgs.nixlore.dev> <20444.rc88186920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20444#discussion_r88298881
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

IMO `maven` shouldn't use `junit` at runtime at all. On a first glance it could be `test dependency` of https://mvnrepository.com/artifact/org.apache.maven.surefire/maven-surefire-common/2.17
Anyway, it's ok if it doesn't break it.
We could try to optimize it later. It may be worth to dig into `mvn dependency:tree` and treat `compile`, `test`, `provided` scopes differently instead of listing `~/.m2` tree.
