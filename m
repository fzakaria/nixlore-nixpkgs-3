From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lsb-release: Fix/replace with a custom Bash script
Date: Wed, 03 Jul 2019 19:29:19 +0000
Message-ID: <64258.c508226360@nixpkgs.nixlore.dev>
In-Reply-To: <64258@nixpkgs.nixlore.dev>
References: <64258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64258#issuecomment-508226360
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re: TODOS

>Choose a license (I used MIT because Nixpkgs uses it, but we could also use something else)

For inclusion in this repo MIT is best.

>Determine if we want to fallback to other files than /etc/os-release

Can be done later. Should not delay this PR.

Also, just support the standard lines.

>Verify the output (LGTM, but I might have missed something)

This script has an additional newline at the end of the output.

Except that identical to debian and ubuntu. :+1: 

```
[davidak@nixos:~]$ /nix/store/slm41d7vfqc6i429d0hn5341li3pi0m6-lsb_release/bin/lsb_release -a
No LSB modules are available.
Distributor ID:	NixOS
Description:	NixOS 19.03.172866.4649b6ef4b5 (Koi)
Release:	19.03.172866.4649b6ef4b5
Codename:	koi

```

```
root@d646ab96b21c:/# lsb_release -a
No LSB modules are available.
Distributor ID:	Debian
Description:	Debian GNU/Linux 9.5 (stretch)
Release:	9.5
Codename:	stretch
```

```
root@ab88485573f0:/# lsb_release -a
No LSB modules are available.
Distributor ID:	Ubuntu
Description:	Ubuntu 18.04.2 LTS
Release:	18.04
Codename:	bionic
```

```
[root@5205a23e9de4 /]# lsb_release -a
LSB Version:	:core-4.1-amd64:core-4.1-noarch:cxx-4.1-amd64:cxx-4.1-noarch:desktop-4.1-amd64:desktop-4.1-noarch:languages-4.1-amd64:languages-4.1-noarch:printing-4.1-amd64:printing-4.1-noarch
Distributor ID:	Fedora
Description:	Fedora release 30 (Thirty)
Release:	30
Codename:	Thirty
```

```
[root@ba72babf3e28 /]# lsb_release -a
LSB Version:	1.4
Distributor ID:	Arch
Description:	Arch Linux
Release:	rolling
Codename:	n/a
```
