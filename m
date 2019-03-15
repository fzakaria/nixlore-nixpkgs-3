From: "ciil" <ciil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: Add support for the REQUIRE_SIGNIN_VIEW option
Date: Fri, 15 Mar 2019 10:53:31 +0000
Message-ID: <57671.c473242299@nixpkgs.nixlore.dev>
In-Reply-To: <57671@nixpkgs.nixlore.dev>
References: <57671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57671#issuecomment-473242299
X-GitHub-Login: ciil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

9406f240a7b5ed68e8e633b8c764cfd69c470696 broke the sqlite test, because the buildFlags as given aren't honored by the go builder. The _order_ of the build flags seems to influence if either PAM or sqlite support is built into the binary. I'm not a go pro, so I haven't yet found a way in which this works, and am currently pretty time constrained. If @artemist wants to look into this, feel free.
