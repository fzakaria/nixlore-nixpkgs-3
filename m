From: "tdimiduk" <tdimiduk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: add misssing which dependency
Date: Fri, 13 May 2016 12:15:44 +0000
Message-ID: <15432.c219026997@nixpkgs.nixlore.dev>
In-Reply-To: <15432@nixpkgs.nixlore.dev>
References: <15432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15432#issuecomment-219026997
X-GitHub-Login: tdimiduk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it doesn't find git it just skips testing the repository status of a directory. 

It might make sense patch xonsh to use a specified git, though though that would involve changing git from an optional dependency to a hard dependency. Upstream wants to be able to install where git isn't present, but since we can guarantee git it would probably be an acceptable change. 

I'll wait and see what @spwhitt has to say.
