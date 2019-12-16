From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/bin/sh` & `/run/current-system/sw/bin/sh` is symlinked to a shell with bash-isms
Date: Mon, 16 Dec 2019 02:57:33 +0000
Message-ID: <74627.c565885231@nixpkgs.nixlore.dev>
In-Reply-To: <74627@nixpkgs.nixlore.dev>
References: <74627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74627#issuecomment-565885231
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I know this is more of pragmatic convention, rather than principal decision. Related https://github.com/NixOS/nixpkgs/issues/1424#issuecomment-60229282

Purifying nixpkgs from bashisms is fine in what you've described. The main problem is actually make it work, and to find nixpkgs maintainers who would like to review such purifications. For example, to test this one should setup an extra Hydra jobset to rebuild world with /bin/sh pointed to dash.

We occasionally get `/bin/sh` problems with some packages, which don't expect Bash being there. So far it wasn't very common issue, maybe that's why it is not pursued by maintainers.

I haven't tried replacing /bin/sh with dash. Have you tried? Does system build/work fine?
