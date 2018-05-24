From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant fails to load when component doesn't have dependencies
Date: Thu, 24 May 2018 15:38:06 +0000
Message-ID: <41028.c391760586@nixpkgs.nixlore.dev>
In-Reply-To: <41028@nixpkgs.nixlore.dev>
References: <41028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41028#issuecomment-391760586
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you setting `extraComponents` by hand? The module should only add available ones.
We could avoid this problem by filtering `extraComponents` to only include the ones that are also in `availableComponents`. However, we should print a warning that the user has added an unavailable component.
EDIT: "Unavailable" is probably not the best description. There is either no component of that name or it isn't listed in `requirements_all.txt`.
