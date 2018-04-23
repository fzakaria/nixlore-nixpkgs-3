From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-jira: init at 1.0.17
Date: Mon, 23 Apr 2018 13:06:21 +0000
Message-ID: <39363.rc183386765@nixpkgs.nixlore.dev>
In-Reply-To: <39363.patch.49f02db58c1f@nixpkgs.nixlore.dev>
References: <39363@nixpkgs.nixlore.dev> <39363.patch.49f02db58c1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39363#discussion_r183386765
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/go-jira/default.nix b/pkgs/applications/misc/go-jira/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +buildGoPackage rec {
> +  name = "go-jira-v1-${version}";
> +  version = "1.0.17";
> +  rev = "b98da3612d6ab0f3872b64ff36e6cf93219fb4d4";
> +
> +  goPackagePath = "gopkg.in/Netflix-Skunkworks/go-jira.v1";
> +
> +  src = fetchgit {

Could you use the tag as rev? Something such as `rev = "v${version}"`.
