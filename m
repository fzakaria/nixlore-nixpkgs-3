From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] linux/make-bootstrap-tools: Add support for a real XZ and HTTPS in curl
Date: Sun, 31 May 2015 02:37:40 +0000
Message-ID: <8081.c107112949@nixpkgs.nixlore.dev>
In-Reply-To: <8081@nixpkgs.nixlore.dev>
References: <8081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8081#issuecomment-107112949
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the first set of patches in two PR's, the steps for migration are:
- Merge this pr into master
- Merge master into staging
- Build a bootstrap-tools tarball in staging
- Replace the bootstrap-tools tarballs in staging and then apply the second patchset when building stdenv.
- Merge staging back into master once everything builds.
