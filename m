From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zip: fixed build phase (i.e. unicode support)
Date: Tue, 15 Dec 2015 10:41:34 +0000
Message-ID: <11736.c164722731@nixpkgs.nixlore.dev>
In-Reply-To: <11736@nixpkgs.nixlore.dev>
References: <11736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11736#issuecomment-164722731
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `buildPhase` was simply ignored, because $makefile wasn't set and the standard `buildPhase` couldn't find a make file in the project's root directory. This lead to zip not properly configured ignoring things like unicode support and large-file support. See Issue https://github.com/NixOS/nixpkgs/issues/11704 for a lengthy explanation.
