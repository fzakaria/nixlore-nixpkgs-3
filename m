From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab-shell: 8.3.3->8.4.1, fix hardcoded paths
Date: Mon, 29 Oct 2018 17:05:07 +0000
Message-ID: <49385.rc229015819@nixpkgs.nixlore.dev>
In-Reply-To: <49385@nixpkgs.nixlore.dev>
References: <49385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49385#discussion_r229015819
X-GitHub-Login: Mic92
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
> ++	return newFromFile("/var/run/gitlab/shell-config.yml")

Should this be `/run` without `/var`?
