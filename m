From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] django: add 2.0 release
Date: Wed, 27 Dec 2017 09:42:56 +0000
Message-ID: <32852.c354085732@nixpkgs.nixlore.dev>
In-Reply-To: <32852@nixpkgs.nixlore.dev>
References: <32852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32852#issuecomment-354085732
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, there can be multiplu LTS at any time (to give time to migrate from one LTS to the other):

![django schedule](https://www.djangoproject.com/s/img/release-roadmap.e844db08610e.png)

however, I am not sure we want to support multiple LTS release at once in nixpkgs. Only one that will be maintained for the lifetime of a nixos release, and if many are available I would say only the most recent.

Anyway, both releases will have an attribute named after its version (`django_1_11` and `django_2_0`), having a `django_lts` attribute is mainly used as an alias and to clearly state that a version is not an outdated one that should be dropped but a legitimate maintained release in nixpkgs.
