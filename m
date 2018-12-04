From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 11.5.0 -> 11.5.1
Date: Tue, 04 Dec 2018 22:02:17 +0000
Message-ID: <51526.rc238856825@nixpkgs.nixlore.dev>
In-Reply-To: <51526.patch.c2b54dcee585@nixpkgs.nixlore.dev>
References: <51526@nixpkgs.nixlore.dev> <51526.patch.c2b54dcee585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51526#discussion_r238856825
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

why was that necessary? To increase readability?
We do set dir to `/run/gitlab` inside above function and pass it as `dir` into here.
