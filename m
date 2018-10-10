From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk/icons: (re)build icon theme caches
Date: Wed, 10 Oct 2018 01:43:19 +0000
Message-ID: <48116.c428409392@nixpkgs.nixlore.dev>
In-Reply-To: <48116@nixpkgs.nixlore.dev>
References: <48116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48116#issuecomment-428409392
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not an xdg thing, it is a gtk thing, so I think it should be in a separate module.

I had thought that we would be able to make a shared cache, but it looks like we still have to do it per-theme, leading to the awkward dance with writing into the directory. That makes me think that we were wrong in saying that it's global state: it is actually per-theme state, so maybe we *should* actually be putting it in the individual theme packages.
