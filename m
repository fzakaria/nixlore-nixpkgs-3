From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab-shell: 8.3.3->8.4.1, fix hardcoded paths
Date: Tue, 30 Oct 2018 11:58:45 +0000
Message-ID: <49385.rc229277253@nixpkgs.nixlore.dev>
In-Reply-To: <49385@nixpkgs.nixlore.dev>
References: <49385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49385#discussion_r229277253
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab-shell/remove-hardcoded-locations.patch b/pkgs/applications/version-management/gitlab-shell/remove-hardcoded-locations.patch
> @@ -1,23 +1,33 @@
> [...]
> +--- gitlab-shell.orig/lib/gitlab_keys.rb	2018-10-29 11:18:37.527010419 +0100
> ++++ gitlab-shell/lib/gitlab_keys.rb	2018-10-29 11:29:39.462454083 +0100
> +@@ -10,7 +10,7 @@
> +   attr_accessor :auth_file, :key
> + 
> +   def self.command(whatever)
> +-    "#{ROOT_PATH}/bin/gitlab-shell #{whatever}"
> ++    "/var/run/current-system/sw/bin/gitlab-shell #{whatever}"

Should also point to `/run/`
