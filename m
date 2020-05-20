From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 6.7.3 -> 7.0.0
Date: Wed, 20 May 2020 13:51:32 +0000
Message-ID: <88242.c631486802@nixpkgs.nixlore.dev>
In-Reply-To: <88242@nixpkgs.nixlore.dev>
References: <88242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88242#issuecomment-631486802
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although I am not the maintainer of this particular package, I am experienced with Go and would support moving to buildGoModule.

The Grafana repository uses Go modules (note `go.mod` and `go.sum` in the repo root) and has removed the vendor folder, so buildGoModule seems appropriate. I use it in the CoreRAD NixOS package as well in the same scenario. (Edit: just realized I haven't bumped CoreRAD yet since removing vendor a few days ago, so this data point is less useful)
