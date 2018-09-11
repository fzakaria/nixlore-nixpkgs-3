From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Non broken fetchcargo
Date: Tue, 11 Sep 2018 20:58:47 +0000
Message-ID: <46362.rc216820247@nixpkgs.nixlore.dev>
In-Reply-To: <46362.patch.7bfa20198afc@nixpkgs.nixlore.dev>
References: <46362@nixpkgs.nixlore.dev> <46362.patch.7bfa20198afc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46362#discussion_r216820247
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/cargo-vendor-normalise.py b/pkgs/build-support/rust/cargo-vendor-normalise.py
> @@ -0,0 +1,41 @@
> [...]
> +
> +
> +def quote(s: str) -> str:
> +    escaped = s.replace('"', r"\"").replace("\n", r"\n").replace("\\", "\\\\")
> +    return '"{}"'.format(escaped)
> +
> +
> +def main() -> None:

I added type checking here and reformatted the code with `black` + some minor readability improvements.
