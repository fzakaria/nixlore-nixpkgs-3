From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] init androidenv.buildGradleApp
Date: Thu, 21 Jun 2018 23:21:48 +0000
Message-ID: <41855.rc197304539@nixpkgs.nixlore.dev>
In-Reply-To: <41855.rc197253103@nixpkgs.nixlore.dev>
References: <41855@nixpkgs.nixlore.dev> <41855.rc197253103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41855#discussion_r197304539
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/build-gradle-app.nix b/pkgs/development/mobile/androidenv/build-gradle-app.nix
> @@ -0,0 +1,105 @@
> [...]
> +    chmod -R 755 local_sdk
> +    export ANDROID_HOME=$buildDir/local_sdk
> +    # Key files cannot be stored in the user's home directory. This
> +    # overrides it.
> +    export ANDROID_SDK_HOME=`pwd`
> +
> +    mkdir -p "$ANDROID_HOME/licenses"
> +    echo -e "\n8933bad161af4178b1185d1a37fbf41ea5269c55" > "$ANDROID_HOME/licenses/android-sdk-license"

I...suppose so!
