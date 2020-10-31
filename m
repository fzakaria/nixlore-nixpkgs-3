From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terminal_tarot: init at 0.1.1
Date: Sat, 31 Oct 2020 14:09:36 +0000
Message-ID: <87688.rc515500897@nixpkgs.nixlore.dev>
In-Reply-To: <87688.patch.7113ce1131e7@nixpkgs.nixlore.dev>
References: <87688@nixpkgs.nixlore.dev> <87688.patch.7113ce1131e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87688#discussion_r515500897
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/terminal_tarot/default.nix b/pkgs/tools/misc/terminal_tarot/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "terminal_tarot";
> +  version = "v0.1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "aswan89";
> +    repo = pname;
> +    rev = version;

```suggestion
    rev = "v${version};
```
