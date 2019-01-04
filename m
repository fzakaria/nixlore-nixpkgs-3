From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go: build each package single-threaded
Date: Fri, 04 Jan 2019 18:56:19 +0000
Message-ID: <53390.c451535061@nixpkgs.nixlore.dev>
In-Reply-To: <53390@nixpkgs.nixlore.dev>
References: <53390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53390#issuecomment-451535061
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @wkennington, who originally wrote this code (assuming my `git blame`-fu is correct)

It looks like this was written prior to Go having support for parallel builds, so I think we should be fine to remove all the `buildGoDir` / `xargs` stuff and just let the Go compiler parallelize things appropriately?
