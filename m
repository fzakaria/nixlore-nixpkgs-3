From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add option to restrict process information to process owners
Date: Wed, 06 Apr 2016 01:07:45 +0000
Message-ID: <14372.c206059769@nixpkgs.nixlore.dev>
In-Reply-To: <14372@nixpkgs.nixlore.dev>
References: <14372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14372#issuecomment-206059769
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/proc` and maybe `/sys` might be special (other filesystems would definitely work). It depends on when `/proc` is actually mounted -- if it's in stage 1 and is not later remounted, it won't work. I would say this is a bug, though.
