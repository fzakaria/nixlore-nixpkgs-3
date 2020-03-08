From: "fishi0x01" <fishi0x01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] creddump: init at 0.3
Date: Sun, 08 Mar 2020 22:06:44 +0000
Message-ID: <78483.rc389409896@nixpkgs.nixlore.dev>
In-Reply-To: <78483.rc389347365@nixpkgs.nixlore.dev>
References: <78483@nixpkgs.nixlore.dev> <78483.rc389347365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78483#discussion_r389409896
X-GitHub-Login: fishi0x01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/creddump/default.nix b/pkgs/tools/security/creddump/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    rev = "debian%2F${version}-1kali2"; # %2F = urlquote("/")
> +    sha256 = "0r3rs2hggsvv619l3fh3c0jli6d3ryyj30ni3hz0nz670z5smzcf";
> +  };
> +
> +  # No setup.py is available
> +  dontBuild = true;
> +  doCheck = false;
> +  pythonPath = with python2Packages; [ pycrypto ];

This is a run-time dependency. If this is not used, you get the following error when executing one of the tools:
```
$ pwdump 
Traceback (most recent call last):
  File "/nix/store/mxbxljjdf4h05975bp594l805xcj767f-creddump-0.3/bin/.pwdump-wrapped", line 26, in <module>
    from framework.win32.hashdump import dump_file_hashes
  File "/nix/store/mxbxljjdf4h05975bp594l805xcj767f-creddump-0.3/bin/framework/win32/hashdump.py", line 24, in <module>
    from Crypto.Hash import MD5
ImportError: No module named Crypto.Hash
```
I added a comment now to make this more transparent. Thx for pointing out :+1:
