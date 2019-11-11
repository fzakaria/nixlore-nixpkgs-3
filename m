From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grub: add support for passwords
Date: Mon, 11 Nov 2019 18:26:10 +0000
Message-ID: <65231.c552557882@nixpkgs.nixlore.dev>
In-Reply-To: <65231@nixpkgs.nixlore.dev>
References: <65231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65231#issuecomment-552557882
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @0x4A6F please state what testing you have done and on what basis you are approving the PR.

I've provisioned a system with `<nixpkgs>=this pr` and used some boilerplate with following config included.
```
# ./include/pr/pr-65231.nix
{ config, pkgs, ... }:
  
# nix run nixpkgs.grub2
# grub-mkpasswd-pbkdf2

{

  boot.loader.grub.users = {
    root = { password_pbkdf2 = "grub.pbkdf2.sha512.10000.redacted"; };
  };

}
```
- [x] booting default entry without `./include/pr/pr-65231.nix`
- [x] booting default entry with `./include/pr/pr-65231.nix`
- [x] denied access to available generations and editing cmdline (with wrong user or wrong password)
- [x] accessing available generations (after input of user and valid password)
- [x] editing cmdline of default entry  (after input of user and valid password)

@JohnAZoidberg, if you could come up with other scenarios, I'm eager to test.
