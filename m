From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fira-code-symbols: 20160811 -> 20191205
Date: Tue, 05 May 2020 13:06:05 +0000
Message-ID: <75034.rc420092802@nixpkgs.nixlore.dev>
In-Reply-To: <75034.patch.a94ef08dfdf1@nixpkgs.nixlore.dev>
References: <75034@nixpkgs.nixlore.dev> <75034.patch.a94ef08dfdf1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75034#discussion_r420092802
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/fira-code/fira_code_patch.py b/pkgs/data/fonts/fira-code/fira_code_patch.py
> @@ -0,0 +1,50 @@
> [...]
> +
> +    output = argvals.output_dir
> +    fonts = argvals.fonts
> +
> +    os.makedirs(output, exist_ok=True)
> +
> +    for f in chain.from_iterable(map(glob, fonts)):
> +        run(f, os.path.join(output, os.path.basename(f)))

I personally prefer using python's ``pathlib`` library vs os, but if this script works, don't fix it!
