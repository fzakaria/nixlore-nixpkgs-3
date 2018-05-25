From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetch-kde-qt: Store downloaded files directly in nix/store
Date: Fri, 25 May 2018 17:00:27 +0000
Message-ID: <40987.c392119854@nixpkgs.nixlore.dev>
In-Reply-To: <40987@nixpkgs.nixlore.dev>
References: <40987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40987#issuecomment-392119854
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any idea why an url is generated in the first run, that does not work? Maybe we can fix it that way.

`wget` needs the full URL, but `fetchurl` takes the trailing part of the URL and appends it to `mirror://kde/`. If `wget` understood the `mirror://` syntax, it would not be a problem; we could use exactly the same URLs for both. We cannot use `curl` like `fetchurl` does because it does not know how to recursively download directories (AFAIK).
