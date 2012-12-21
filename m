From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: remove helpers from pythonPackages
Date: Fri, 21 Dec 2012 23:25:29 +0000
Message-ID: <69.c11630379@nixpkgs.nixlore.dev>
In-Reply-To: <69@nixpkgs.nixlore.dev>
References: <69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69#issuecomment-11630379
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, better:

`pkgs.lib.filter (v: (v.type or null) == "derivation") (pkgs.lib.attrValues pkgs.pythonPackages)`
