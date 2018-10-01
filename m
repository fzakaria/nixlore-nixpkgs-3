From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: helpers/content.go: call rst2html directly to render content
Date: Mon, 01 Oct 2018 17:41:56 +0000
Message-ID: <47600.rc221695888@nixpkgs.nixlore.dev>
In-Reply-To: <47600@nixpkgs.nixlore.dev>
References: <47600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47600#discussion_r221695888
X-GitHub-Login: Mic92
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

This could be even incorrect if `python` is not the correct version python version for `rst2html`. Can you also open an issue upstream? They really only should do this on windows in my opinion and even there this probably also will work if rst2html is associated with the correct extension (i.e. rst2html.py).
