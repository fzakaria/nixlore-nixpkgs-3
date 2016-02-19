From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Simplify fetchurl assertion logic.
Date: Fri, 19 Feb 2016 09:00:31 +0000
Message-ID: <13111.c186122269@nixpkgs.nixlore.dev>
In-Reply-To: <13111@nixpkgs.nixlore.dev>
References: <13111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13111#issuecomment-186122269
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifying ~~both~~ none of `url` and `urls` makes no sense, I believe, so we might as well replace it by and _exclusive_ or: `assert (urls == []) != (url == "");`. (EDITed)
