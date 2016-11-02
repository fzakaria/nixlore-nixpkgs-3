From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rPackages.XML cannot find xml2-config
Date: Wed, 02 Nov 2016 22:28:02 +0000
Message-ID: <20105.c258018777@nixpkgs.nixlore.dev>
In-Reply-To: <20105@nixpkgs.nixlore.dev>
References: <20105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20105#issuecomment-258018777
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think b2113f78 would need backport to stable, and perhaps other changes. /cc @peti (author of most of late changes there)

There are a couple intriguing points for me:
- specifying `.dev` in *build inputs shouldn't be required &ndash; I suppose it's due to some non-standard overriding done;
- it seems like native and non-native inputs are switched &ndash; the expressions pass `.dev` etc. inputs as native and `pkgconfig` etc. as non-native.
