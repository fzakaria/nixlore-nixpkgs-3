From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scc: init at 2.8.0
Date: Wed, 09 Oct 2019 16:30:07 +0000
Message-ID: <70830.rc333113020@nixpkgs.nixlore.dev>
In-Reply-To: <70830.patch.c7643dba2512@nixpkgs.nixlore.dev>
References: <70830@nixpkgs.nixlore.dev> <70830.patch.c7643dba2512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70830#discussion_r333113020
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/scc/default.nix b/pkgs/development/tools/misc/scc/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    repo = "scc";
> +    rev = "v${version}";
> +    sha256 = "1g55aahr8j93jc1k2zgpnyxgp7ddn5137vjf8dafsmqp4m2qjq6g";
> +  };
> +
> +  goPackagePath = "github.com/boyter/scc";
> +
> +  meta = {

```suggestion
  meta = with stdenv.lib; {
```
