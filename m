From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trouble building libreoffice-fresh (5.2.1.2)
Date: Thu, 29 Sep 2016 09:32:40 +0000
Message-ID: <19071.c250417232@nixpkgs.nixlore.dev>
In-Reply-To: <19071@nixpkgs.nixlore.dev>
References: <19071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19071#issuecomment-250417232
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have trouble building libreoffice-fresh from the latest nixos-unstable. A single assertion seems to be failing:
> 
> ```
> /tmp/nix-build-libreoffice-5.2.1.2.drv-0/libreoffice-5.2.1.2/sal/qa/osl/file/osl_File.cxx:284:osl_FileBase::SystemPath_FileURL::getSystemPathFromFileURL_005
> assertion failed
> - Expression: ( ::osl::FileBase::E_None == nError ) || ( nError == ::osl::FileBase::E_NOENT )
> - In deleteTestDirectory function: remove Directory file:///tmp/????'??zhgb18030
> ```

Note: this is a test about file URL handling with CJK encoding.

> I am using ZFS and /tmp is a tmpfs mount, e.g.:
> 
> ```
>  fileSystems."/tmp" = {
>    device = "tmp";
>    fsType = "tmpfs";
>  };
> ```
> 
> Could that be the issue?

Can you check whether your ZFS ends up in a `utf8only` mode?
