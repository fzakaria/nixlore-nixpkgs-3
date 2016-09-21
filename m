From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: md5 -> sha256
Date: Wed, 21 Sep 2016 05:02:10 +0000
Message-ID: <18802.rc79760983@nixpkgs.nixlore.dev>
In-Reply-To: <18802.patch.356bae0aa9c8@nixpkgs.nixlore.dev>
References: <18802@nixpkgs.nixlore.dev> <18802.patch.356bae0aa9c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18802#discussion_r79760983
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/generate-libreoffice-srcs.py b/pkgs/applications/office/libreoffice/generate-libreoffice-srcs.py
> @@ -8,28 +8,61 @@
> [...]
>  
> -        print('  name = "{}";'.format(x['tarball']))
> -        print('  md5 = "{}";'.format(x['md5']))
> -        print('  brief = {};'.format('true' if x['brief'] else 'false'))
> +        url = (
> +            'http://dev-www.libreoffice.org/src/{}{}'.format(
> +                x.get('subdir', ''), tarball)
> +            if x['brief'] else

Infix `if`? Why not normal prefix `if`? I think indentation pattern will be more readable for people not writing Python/Ruby/Perl as their main language…
