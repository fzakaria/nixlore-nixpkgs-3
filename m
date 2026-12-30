From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.qrcode: 8.2 -> 8.3.1
Date: Wed, 30 Dec 2026 09:11:48 +0000
Message-ID: <607676.rc5096235024@nixpkgs.nixlore.dev>
In-Reply-To: <607676.rc5094986368@nixpkgs.nixlore.dev>
References: <607676@nixpkgs.nixlore.dev> <607676.rc5094986368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607676#discussion_r5096235024
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230091148.78w_AJdR-1_IZ3iqTiDuooXgoKaYQM1chZQtja-wjSc@z>

> diff --git a/pkgs/development/python-modules/qrcode/default.nix b/pkgs/development/python-modules/qrcode/default.nix
> @@ -19,26 +17,19 @@
> [...]
>    };
>  
>    build-system = [ poetry-core ];
>  
> -  optional-dependencies = {
> -    pil = [ pillow ];
> -    png = [ pypng ];
> -    all = [

My mistake: I was looking at the wrong revision of upstream `pyproject.toml`.

Upstream will remove the `pypng` dependency for 9.0, but [they are still there in 8.3.1](https://github.com/lincolnloop/python-qrcode/blob/v8.3.1/pyproject.toml#L36-L39).

I'll revert.
