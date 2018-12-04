From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 11.5.0 -> 11.5.1
Date: Tue, 04 Dec 2018 22:14:25 +0000
Message-ID: <51526.rc238860423@nixpkgs.nixlore.dev>
In-Reply-To: <51526.rc238856825@nixpkgs.nixlore.dev>
References: <51526@nixpkgs.nixlore.dev> <51526.rc238856825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51526#discussion_r238860423
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/gitlab-shell/remove-hardcoded-locations.patch b/pkgs/applications/version-management/gitlab/gitlab-shell/remove-hardcoded-locations.patch
> @@ -25,7 +25,7 @@ index 435cb29..078c1df 100644
>   
>   func NewFromDir(dir string) (*Config, error) {
>  -	return newFromFile(path.Join(dir, configFile))
> -+	return newFromFile(path.Join(dir, "shell-config.yml"))
> ++	return newFromFile("/run/gitlab/shell-config.yml")

reply from @globin via another channel: there were multiple callers of NewFromDir, und by patching it here we catch all.
