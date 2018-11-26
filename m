From: "mredaelli" <mredaelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.affine: init at 2.2.1
Date: Mon, 26 Nov 2018 12:56:34 +0000
Message-ID: <50951.rc236242821@nixpkgs.nixlore.dev>
In-Reply-To: <50951.rc236203617@nixpkgs.nixlore.dev>
References: <50951@nixpkgs.nixlore.dev> <50951.rc236203617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50951#discussion_r236242821
X-GitHub-Login: mredaelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snug/default.nix b/pkgs/development/python-modules/snug/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    owner = "ariebovenberg";
> +    repo = "snug";
> +    rev = "v${version}";
> +    sha256 = "0jmg0sivz9ljazlnsrrqaizrb3r7asy5pa0dj3idx49gbig4589i";
> +  };
> +
> +  buildInputs = [ glibcLocales ];
> +  LC_ALL = "en_US.UTF-8";

Without it, I still get
```
  File "setup.py", line 21, in <module>
    long_description=read('README.rst') + '\n\n' + read('HISTORY.rst'),
  File "setup.py", line 9, in read
    return rfile.read()
  File "/nix/store/yk7hci7pg3n2kyjh8il317wvd5nam3aw-python3-3.6.7/lib/python3.6/encodings/ascii.py", line 26, in decode
    return codecs.ascii_decode(input, self.errors)[0]
UnicodeDecodeError: 'ascii' codec can't decode byte 0xf0 in position 5: ordinal not in range(128)
```
