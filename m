From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python buildout is broken after change to use wheels internally
Date: Wed, 06 Jan 2016 18:25:08 +0000
Message-ID: <12141.c169410744@nixpkgs.nixlore.dev>
In-Reply-To: <12141@nixpkgs.nixlore.dev>
References: <12141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12141#issuecomment-169410744
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar About a). At least my issue seem to be that packages with namespace marker __init__.pys get packed and installed so that those markers get removed and replaced with "implicit" namespace packages and .pth file (to support Python < 3.3, I'd guess). Preventing that (preserving and relying namespace __init__.py files) should fix these issues. But I don't know yet, why wheel does that (adds .pth file and removes namespace packages), is that configurable or otherwise fixable.
