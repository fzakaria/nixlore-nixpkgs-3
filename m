From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab-runner: add package and service
Date: Wed, 21 Sep 2016 09:39:26 +0000
Message-ID: <18694.rc79795123@nixpkgs.nixlore.dev>
In-Reply-To: <18694.rc79783652@nixpkgs.nixlore.dev>
References: <18694@nixpkgs.nixlore.dev> <18694.rc79783652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18694#discussion_r79795123
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/gitlab-runner/default.nix b/pkgs/development/tools/continuous-integration/gitlab-runner/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    ln -sf gitlab-ci-multi-runner $bin/bin/gitlab-runner
> +  '';
> +
> +  meta = with lib; {
> +    description = "GitLab Runner the continous integration executor of GitLab";
> +    license = licenses.mit;
> +    homepage = "https://about.gitlab.com/gitlab-ci/";
> +    platforms = platforms.unix;

Not necessarily, it depends on the configuration. Gitlab Runner can be configured to use a remote docker or no not use docker at all by using on of the other runners like described [here](https://gitlab.com/gitlab-org/gitlab-ci-multi-runner/blob/master/docs/configuration/advanced-configuration.md).
