From: "selaux" <selaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: init at 11.5.0
Date: Fri, 21 Dec 2018 10:20:04 +0000
Message-ID: <48911.c449348155@nixpkgs.nixlore.dev>
In-Reply-To: <48911@nixpkgs.nixlore.dev>
References: <48911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48911#issuecomment-449348155
X-GitHub-Login: selaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the PR for `11.5.0` (though I cannot update the title).

I invested a little time and it seems like NodeJS `11.5.0` builds just fine for me when disabling the shared `http-parser`, as is already done on darwin. I needed to do this because this flag now stands for `--use-shared-http-parser-and-llhttp`, so we would need to provide both as shared libraries and I don't know how to build and provide llhttp: https://github.com/nodejs/llhttp. We could investigate some more and create a patch to change the behavior of the flag to only include `http-parser`, but I dont know if it is worth the effort. I checked the Arch PKGBUILD and they seem to go down the same route: https://git.archlinux.org/svntogit/community.git/commit/trunk?h=packages/nodejs&id=92bc2704be32fb47b8466045e9bcb1b8596c4424

Please test the current version. I still don't understand why the `11.0.0` variant of the PR failed though. Maybe too many (open) files?
