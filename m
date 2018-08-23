From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] radare2: 2.7.0 -> 2.8.0, radare2-cutter: 1.6 -> 1.7, refactor
Date: Thu, 23 Aug 2018 09:25:25 +0000
Message-ID: <44650.rc212240327@nixpkgs.nixlore.dev>
In-Reply-To: <44650.patch.36d8beb426a1@nixpkgs.nixlore.dev>
References: <44650@nixpkgs.nixlore.dev> <44650.patch.36d8beb426a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44650#discussion_r212240327
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/radare2/update.py b/pkgs/development/tools/analysis/radare2/update.py
> @@ -18,50 +20,107 @@ def sh(*args: str) -> str:
> [...]
>          release = json.load(response)  # type: ignore
> -    version = release["tag_name"]
> -    with tempfile.TemporaryDirectory() as dirname:
> +    return release["tag_name"]
> +
> +
> +def get_r2_cutter_rev() -> str:
> +    url = "https://api.github.com/repos/radareorg/cutter/contents/"

This should be the current version of cutter not the latest. I probably need to fix this in future.
