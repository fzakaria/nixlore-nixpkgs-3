From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] java-service-wrapper: init at 3.5.41
Date: Sun, 17 Nov 2019 10:43:08 +0000
Message-ID: <67824.rc347129344@nixpkgs.nixlore.dev>
In-Reply-To: <67824@nixpkgs.nixlore.dev>
References: <67824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67824#discussion_r347129344
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/java-service-wrapper/default.nix b/pkgs/misc/java-service-wrapper/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  nativeBuildInputs = [ ant ];
> +
> +  buildPhase = ''
> +    export ANT_HOME=${ant}
> +    export JAVA_HOME=${jdk}/lib/openjdk/jre/
> +    export JAVA_TOOL_OPTIONS=-Djava.home=$JAVA_HOME
> +    export CLASSPATH=${jdk}/lib/openjdk/lib/tools.jar
> +    sed 's/ testsuite$//' -i src/c/Makefile-linux-x86-64.make

Document why the test suite is being ignored.
