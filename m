From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building a react-native Android project fails (gradle)
Date: Fri, 26 Sep 2025 06:20:05 +0000
Message-ID: <72220.c3336950207@nixpkgs.nixlore.dev>
In-Reply-To: <72220@nixpkgs.nixlore.dev>
References: <72220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72220#issuecomment-3336950207
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out it is actually the gradle wrapper (the [recommended](https://docs.gradle.org/current/userguide/gradle_wrapper.html), yet extremely yucky, usage) that [accepts `$GRADLE_OPTS`](https://github.com/gradle/gradle/blob/b03db5911f741cbd854bf7c9cc2d0806d646e0bd/gradlew#L242) and passes it to `gradle` itself as CLI flags. When you obtain `gradle` through Nix, this step is skipped.

Adding a custom wrapper like the following into Nix shell instead of `pkgs.gradle` (in addition to setting the `GRADLE_OPTS` environment variable from [above](https://github.com/NixOS/nixpkgs/issues/72220#issuecomment-630672869)) appears to fix this:

```nix
(pkgs.writeShellScriptBin "gradle" ''
  ${lib.getExe pkgs.gradle} $GRADLE_OPTS "$@"
'')
```

Looking at the [Gradle docs](https://docs.gradle.org/8.14/userguide/build_environment.html#setting_a_project_property), it should also be possible to set property values using a separate environment variable `ORG_GRADLE_PROJECT_android.aapt2FromMavenOverride` accepted directly by Gradle, not the wrapper. But that is not possible here because environment variable names cannot contain periods and Gradle [currently](https://github.com/gradle/gradle/blob/2b933c1f653fa3b3f31f282f83333014d390ef61/subprojects/core/src/main/java/org/gradle/initialization/properties/DefaultGradlePropertiesLoader.java) does not appear to do any mangling. See also https://github.com/gradle/gradle/issues/18087.
