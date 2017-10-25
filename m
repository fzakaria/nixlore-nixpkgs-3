From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update jupyter and enable a few tests
Date: Wed, 25 Oct 2017 10:14:09 +0000
Message-ID: <30762.rc146810700@nixpkgs.nixlore.dev>
In-Reply-To: <30762.rc146783192@nixpkgs.nixlore.dev>
References: <30762@nixpkgs.nixlore.dev> <30762.rc146783192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30762#discussion_r146810700
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notebook/default.nix b/pkgs/development/python-modules/notebook/default.nix
> @@ -21,32 +22,39 @@
> [...]
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "1cea3bbbd03c8e5842a1403347a8cc8134486b3ce081a2e5b1952a00ea66ed54";
> +    sha256 = "1sh3jkkmjzv17c3r8ii3kfhpxi6dkjk846b2lfy71g9qwqdcvbvz";
>    };
>  
> -  LC_ALL = "en_US.UTF-8";
> +  LC_ALL = "en_US.utf8";

Interesting on ubuntu/archlinux always the first notation is used in `/etc/locale.gen`. Python seems to accept both variants:

```console
$ LC_ALL=en_US.utf8 python -c 'import locale; print(locale.getdefaultlocale())'
('en_US', 'UTF-8')
$ LC_ALL=en_US.UTF-8 python -c 'import locale; print(locale.getdefaultlocale())'
('en_US', 'UTF-8')
```
