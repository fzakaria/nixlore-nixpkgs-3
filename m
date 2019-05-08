From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcc: init at 5.5.1
Date: Wed, 08 May 2019 15:17:27 +0000
Message-ID: <61146.rc282115311@nixpkgs.nixlore.dev>
In-Reply-To: <61146.patch.8b84ee218bcb@nixpkgs.nixlore.dev>
References: <61146@nixpkgs.nixlore.dev> <61146.patch.8b84ee218bcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61146#discussion_r282115311
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/kcc/default.nix b/pkgs/applications/graphics/kcc/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +    sha256 = "5dbee5dc5ee06a07316ae5ebaf21ffa1970094dbae5985ad735e2807ef112644";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [ pillow pyqt5 psutil python-slugify raven ];
> +
> +  meta = {
> +    description = "Python app to convert comic/manga files or folders to EPUB, Panel View MOBI or E-Ink optimized CBZ.";
> +    homepage = https://kcc.iosphe.re;

We're likely going to deprecate unquoted URL syntax soon, when RFC 45 is approved.

```suggestion
    homepage = "https://kcc.iosphe.re";
```
