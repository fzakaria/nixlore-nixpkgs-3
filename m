From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Python: use separate output for tkinter
Date: Wed, 12 Oct 2016 13:06:49 +0000
Message-ID: <19309.rc83000146@nixpkgs.nixlore.dev>
In-Reply-To: <19309.rc82999731@nixpkgs.nixlore.dev>
References: <19309@nixpkgs.nixlore.dev> <19309.rc82999731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19309#discussion_r83000146
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.md b/doc/languages-frameworks/python.md
> @@ -422,7 +422,7 @@ exists.
>  
>  #### Missing `tkinter` module standard library
>  
> -To reduce closure size the `Tkinter`/`tkinter` module is available as `python.tkinter`.
> +To reduce closure size the `Tkinter`/`tkinter` is put in a separate output. The `tkinter` is available as `python35Packages.tkinter`.

In these docs I mix a lot between the different sets. The idea behind it is that the reader sees that these things are valid for all interpreter versions. However, maybe it is better to just always stick with `pythonPackages` and mention only once that other sets can be used as well.
