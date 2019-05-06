From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: refactor
Date: Mon, 06 May 2019 15:29:32 +0000
Message-ID: <60664.rc281236123@nixpkgs.nixlore.dev>
In-Reply-To: <60664.rc280287432@nixpkgs.nixlore.dev>
References: <60664@nixpkgs.nixlore.dev> <60664.rc280287432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60664#discussion_r281236123
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/doc/tests/gui-01.nix b/pkgs/tools/security/ghidra/doc/tests/gui-01.nix
> @@ -0,0 +1,16 @@
> +# Expected result:
> +# A Ghidra GUI instance should start with the scala loader plugin listed under
> +#  File -> Install Extensions
> +let pkgs = import <nixpkgs> {}; in

You can use a relative path like:

```
let pkgs = import ../../../../../../ {}; in
```
