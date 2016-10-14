From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zk-shell:: init at 1.0.0
Date: Fri, 14 Oct 2016 07:14:51 +0000
Message-ID: <19538.rc83368548@nixpkgs.nixlore.dev>
In-Reply-To: <19538.patch.725544fd9e56@nixpkgs.nixlore.dev>
References: <19538@nixpkgs.nixlore.dev> <19538.patch.725544fd9e56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19538#discussion_r83368548
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zk-shell/default.nix b/pkgs/applications/misc/zk-shell/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +buildPythonApplication rec {
> +  version = "1.0.0";
> +  name = "zk-shell-" + version;
> +
> +  src = fetchFromGitHub {
> +    owner = "rgs1";
> +    repo = "zk_shell";
> +    rev = "a59979de4e0c3747378a88e93e79a76ba34d2458";

you can reuse `version` here:

```
rev = "v${version}";
```
