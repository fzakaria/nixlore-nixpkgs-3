From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nltk: init at 3.2.2
Date: Thu, 09 Mar 2017 08:00:50 +0000
Message-ID: <23659.rc105104374@nixpkgs.nixlore.dev>
In-Reply-To: <23659.patch.1fa6ecb48d82@nixpkgs.nixlore.dev>
References: <23659@nixpkgs.nixlore.dev> <23659.patch.1fa6ecb48d82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23659#discussion_r105104374
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -283,6 +283,35 @@ in {
>    # version of nixpart.
>    nixpart0 = callPackage ../tools/filesystems/nixpart/0.4 { };
>  
> +  nltk = buildPythonPackage rec {

We have a new policy for python to put python packages into a separate file and only reference them here:

See also:

```
$ chromium "file://$(nix-build --no-out-link doc)//share/doc/nixpkgs/manual.html#contributing-guidelines"
```
