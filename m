From: "ali-abrar" <ali-abrar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] init androidenv.buildGradleApp
Date: Fri, 22 Jun 2018 12:02:17 +0000
Message-ID: <41855.c399419301@nixpkgs.nixlore.dev>
In-Reply-To: <41855@nixpkgs.nixlore.dev>
References: <41855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41855#issuecomment-399419301
X-GitHub-Login: ali-abrar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are there specific bugs or sources of instability you’re thinking of? What
features would you want it to have?
On Thu, Jun 21, 2018 at 9:36 PM Will Fancher <notifications@github.com>
wrote:

> *@ElvishJerricco* commented on this pull request.
> ------------------------------
>
> In pkgs/development/mobile/androidenv/build-gradle-app.nix
> <https://github.com/NixOS/nixpkgs/pull/41855#discussion_r197320193>:
>
> > +    if [ -d "$DEPENDENCIES/m2" ] ; then
> +      cp -RL "$DEPENDENCIES"/m2/* .m2/repository/
> +    fi
> +    chmod -R 755 .m2
> +    mkdir -p .m2/repository/com/android/support
> +    cp -RL local_sdk/extras/android/m2repository/com/android/support/* .m2/repository/com/android/support/
> +    cp -RL local_sdk/extras/google/m2repository/* .m2/repository/
> +    gradle ${gradleTask} --offline --no-daemon -g ./tmp -Dmaven.repo.local=`pwd`/.m2/repository
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    mv ${buildDirectory}/build/outputs/apk/*.apk $out
> +
> +    mkdir -p $out/nix-support
> +    echo "file binary-dist \"$(echo $out/*.apk)\"" > $out/nix-support/hydra-build-products
>
> No idea what this does
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/41855#discussion_r197320193>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AHFpRq9AMxQCxiIQfnxc59Nw6m_WHDcOks5t_EovgaJpZM4UjF43>
> .
>
