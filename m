From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab-runner: add package and service
Date: Wed, 21 Sep 2016 08:33:29 +0000
Message-ID: <18694.rc79783652@nixpkgs.nixlore.dev>
In-Reply-To: <18694.patch.373b37f179d1@nixpkgs.nixlore.dev>
References: <18694@nixpkgs.nixlore.dev> <18694.patch.373b37f179d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18694#discussion_r79783652
X-GitHub-Login: Mic92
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

Must this service be deployed on the same machine as docker?
If so, is this portable to other platforms but linux x86_64 and arm?
