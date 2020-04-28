From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowbar: init at unstable-2020-04-23
Date: Tue, 28 Apr 2020 18:52:19 +0000
Message-ID: <85797.rc416846420@nixpkgs.nixlore.dev>
In-Reply-To: <85797.patch.2d39da6ab5b0@nixpkgs.nixlore.dev>
References: <85797@nixpkgs.nixlore.dev> <85797.patch.2d39da6ab5b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85797#discussion_r416846420
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/crowbar/default.nix b/pkgs/tools/security/crowbar/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "crowbar";
> +  version = "unstable-2020-04-23";
> +
> +  disabled = !python3Packages.isPy3k;
> +

since this isn't going into `python-modules`, and passing the interpreter version, we can get rid of this.
```suggestion
```
