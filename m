From: "krav" <krav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab-shell: 8.3.3->8.4.1, fix hardcoded paths
Date: Tue, 30 Oct 2018 14:51:53 +0000
Message-ID: <49385.rc229339450@nixpkgs.nixlore.dev>
In-Reply-To: <49385.rc229334000@nixpkgs.nixlore.dev>
References: <49385@nixpkgs.nixlore.dev> <49385.rc229334000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49385#discussion_r229339450
X-GitHub-Login: krav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab-shell/remove-hardcoded-locations.patch b/pkgs/applications/version-management/gitlab-shell/remove-hardcoded-locations.patch
> @@ -1,23 +1,33 @@
> [...]
> -index 1452f95..2b40327 100644
> ---- a/lib/gitlab_shell.rb
> -+++ b/lib/gitlab_shell.rb
> -@@ -180,7 +180,8 @@ class GitlabShell
> -     end
> + func NewFromDir(dir string) (*Config, error) {
> +-	return newFromFile(path.Join(dir, configFile))
> ++	return newFromFile("/run/gitlab/shell-config.yml")

`os.Getwd()`, which I assume is the `gitlab` homedir, `/var/gitlab/state/home`. Note that this part of the patch is already included in nixpkgs.
