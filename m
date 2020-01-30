From: "gustavderdrache" <gustavderdrache@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildLayeredImage: store all paths passed in final layer
Date: Thu, 30 Jan 2020 14:43:41 +0000
Message-ID: <78786.c580285865@nixpkgs.nixlore.dev>
In-Reply-To: <78786@nixpkgs.nixlore.dev>
References: <78786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78786#issuecomment-580285865
X-GitHub-Login: gustavderdrache
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we want to avoid that bug, why not package `bashInteractive` instead of `bash` in the image and increase `maxLayers`? `bashInteractive` has readline in its closure so there will be a few extra layers to work with in the test case.
