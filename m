From: "shreyanshk" <shreyanshk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: helpers/content.go: call rst2html directly to render content
Date: Tue, 02 Oct 2018 05:41:24 +0000
Message-ID: <47600.rc221829925@nixpkgs.nixlore.dev>
In-Reply-To: <47600.rc221695888@nixpkgs.nixlore.dev>
References: <47600@nixpkgs.nixlore.dev> <47600.rc221695888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47600#discussion_r221829925
X-GitHub-Login: shreyanshk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hugo/010-call-rst2html-directly.patch b/pkgs/applications/misc/hugo/010-call-rst2html-directly.patch
> @@ -0,0 +1,51 @@
> [...]
> +--- a/helpers/content.go
> ++++ b/helpers/content.go
> +@@ -664,21 +664,9 @@ func getRstExecPath() string {
> + 	return path
> + }
> +
> +-func getPythonExecPath() string {
> +-	path, err := exec.LookPath("python")

I know. I am unable to follow their reasoning as well.
I opened an issue upstream like a month ago but haven't received any response at all.
I think it's maybe because Nix is not on their priority list as they have quite a many other issues open. So, maybe we can apply the patch ourselves.

Of all the platforms where Nix works, except Windows, all natively support shebangs.
And, on Windows, Nix works under WSL (experimental) which supports shebangs. So, I believe, we can directly call rst2html for our use case without any issues.
