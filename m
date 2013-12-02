From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix ntrack for latest libnl release
Date: Mon, 02 Dec 2013 19:00:47 +0000
Message-ID: <1319.c29646625@nixpkgs.nixlore.dev>
In-Reply-To: <1319@nixpkgs.nixlore.dev>
References: <1319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1319#issuecomment-29646625
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The comment was questioning whether it was enough due to the pointer type mismatch. The correction to the posted patch is incorporated in this change, which also uses OBJ_CAST to cast from nl_object_ops to an nl_object. Supposedly this is perfectly valid.

Such a cast looks risky…

Do you know any application to test this (I added an override to use
older libnl before seeing your patch, so these options could be 
compared)?
