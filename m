From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.luazlib: fix on darwin
Date: Tue, 31 Jan 2017 20:23:14 +0000
Message-ID: <22306.c276480764@nixpkgs.nixlore.dev>
In-Reply-To: <22306@nixpkgs.nixlore.dev>
References: <22306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22306#issuecomment-276480764
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the suggestion, Vladimír. Unfortunately, it seems that updating does not help: the Makefile did not apparently change between versions 0.4 and 1.1.

However, removing the `-llua` from the Makefile  makes the build go through for all three lua versions (on darwin; let’s see what travis says for linux).
