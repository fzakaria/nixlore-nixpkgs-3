From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `dockerTools.buildImage` fails
Date: Thu, 21 Sep 2017 10:36:24 +0000
Message-ID: <29636.c331119074@nixpkgs.nixlore.dev>
In-Reply-To: <29636@nixpkgs.nixlore.dev>
References: <29636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29636#issuecomment-331119074
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be broken because we are now using Skopeo to pull image (instead of Docker deamon) and the image that Skopeo pulls doesn't have to same format than before.
I think we then have to change the way we use the base image in the `buildImage` expression.
