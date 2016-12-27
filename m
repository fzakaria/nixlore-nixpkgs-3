From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] ddclient: Make it work.
Date: Tue, 27 Dec 2016 00:37:18 +0000
Message-ID: <21417.c269251999@nixpkgs.nixlore.dev>
In-Reply-To: <21417@nixpkgs.nixlore.dev>
References: <21417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21417#issuecomment-269251999
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Comparison fix: The comparison always fails in the existing code, presumably because strings do not compare equal to their equivalent path. This doesn't make nixos-rebuild fail, but it leads to ddclient crashing on startup because /etc/ddclient.conf is not actually generated.
