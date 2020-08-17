From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchgit: add SRI hash support
Date: Mon, 17 Aug 2020 09:22:49 +0000
Message-ID: <79987.c674767184@nixpkgs.nixlore.dev>
In-Reply-To: <79987@nixpkgs.nixlore.dev>
References: <79987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79987#issuecomment-674767184
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @edolstra 

I think it's really important we decide what the attribute for https://github.com/NixOS/nixpkgs/pull/79987#discussion_r378735698 is going to be. There's already some stigma on base64 encoding and sri in nixpkgs https://github.com/NixOS/nixpkgs/pull/89423 https://github.com/NixOS/nixpkgs/pull/89423 and this is awfully difficult, for example, to explain to people that they can't use `hash` in `fetchFromGitHub` correctly because if they set `fetchSubmodules = true` the fetcher will be `fetchgit` which doesn't support `hash` yet...
