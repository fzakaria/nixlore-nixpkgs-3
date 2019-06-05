From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcompare: init at 4.2.10.23938
Date: Wed, 05 Jun 2019 11:31:22 +0000
Message-ID: <62708.rc290693487@nixpkgs.nixlore.dev>
In-Reply-To: <62708.patch.803108a1a6b3@nixpkgs.nixlore.dev>
References: <62708@nixpkgs.nixlore.dev> <62708.patch.803108a1a6b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62708#discussion_r290693487
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/bcompare/default.nix b/pkgs/applications/version-management/bcompare/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    description = "GUI application that allows to quickly and easily compare files and folders";
> +    longDescription = ''
> +        Beyond Compare is focused. Beyond Compare allows you to quickly and easily compare your files and folders.  By using simple, powerful commands you can focus on the differences you're interested in and ignore those you're not.  You can then merge the changes, synchronize your files, and generate reports for your records.
> +    '';
> +    homepage = https://www.scootersoftware.com;
> +    license = stdenv.lib.licenses.unfree;
> +    maintainers = [ maintainers.ktor ];
> +    platforms = platforms.linux;

If you download the `amd64` binary then other architectures won't work either.
```suggestion
    platforms = [ "x86_64-linux" ];
```
