From: "Enteee" <Enteee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: apply patch to allow import of key updates without user ids
Date: Wed, 19 Feb 2020 22:39:39 +0000
Message-ID: <80266.c588510157@nixpkgs.nixlore.dev>
In-Reply-To: <80266@nixpkgs.nixlore.dev>
References: <80266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80266#issuecomment-588510157
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to collect some background information which might help a possible reviewer. **NOTE**: I am by no means an expert on this topic. @Valodim: please correct me if I am wrong.

* This is needed in order to facilitate a switch to `keys.openpgp.org` which does not send any user-ids for unverified users.
* This does not solve existing issues when downloading poisoned certificates from SKS keyservers.
* Werner Koch is reluctant to merge this. After crawling through a lot of the discussions on dev.gnupg.org I do think I have found the reason why:
> Re 3.: I am still unconvinced about the use cases for accepting keys without user-id. In contrast to pgp-2, gpg has always had the policy to allow only keys with a user-id and futher only with valid, ie. signed, user-ids. The reason for this is that properties of the key are carried in the self-signature of the user-id. It is possible to take them also from so-called direct-key-signatures, but we do not have much experience with that feature and thus I fear that this will have severe regressions to the ecosystem. RFC-4880 even requires the user id and the planned change in rfc4880bis is merely for a very limited use case on embedded devices where there is no space for a user-id.
-- [Source](https://dev.gnupg.org/T4604#127844)
* Patch-state in other distributions (19. Feb. 2020):
  - [x] [Fedora included since  2.2.18-3 ( 04 Jan 2020 )](https://apps.fedoraproject.org/packages/gnupg2/changelog/)
  - [x] [Debian](https://sources.debian.org/src/gnupg2/2.2.12-1+deb10u1/debian/patches/series/)
  - [ ] [Gentoo](https://gitweb.gentoo.org/repo/gentoo.git/tree/app-crypt/gnupg)
  - [ ] [Arch Linux](https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/gnupg)
  - [ ] [Void Linux](https://github.com/void-linux/void-packages/tree/master/srcpkgs/gnupg)
* Personally this would have helped me a few days ago. Therefore, from a usability perspective I would like to see this merged. But I am a bit worried that this might have a possible security impact.
