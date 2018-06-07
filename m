From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Point nix at curl 7.59.0
Date: Thu, 07 Jun 2018 01:23:00 +0000
Message-ID: <41452.c395262974@nixpkgs.nixlore.dev>
In-Reply-To: <41452@nixpkgs.nixlore.dev>
References: <41452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41452#issuecomment-395262974
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding is that upstream recognizes that the threaded resolver is a bit more difficult to use than the blocking and the asynchronous resolvers, and can not change that. (https://github.com/curl/curl/issues/2636#issuecomment-394859741) I propose that we build Nix with curl with the asynchronous resolver in `master` (#41609), and then build the default `curl` with the asynchronous resolver in `staging`.
