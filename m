From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support launching gnome-shell with RT scheduling
Date: Sat, 19 Oct 2019 12:55:34 +0000
Message-ID: <71381.c544140816@nixpkgs.nixlore.dev>
In-Reply-To: <71381@nixpkgs.nixlore.dev>
References: <71381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71381#issuecomment-544140816
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No it shouldn't. We only drop inheritable to prevent the ambient set being passed on, while keeping effective and permitted for gnome-shell. (it might be possible to drop the ambient set with `prctl`, but I went with just clearing inheritable): 
```
  capng_clear(CAPNG_SELECT_BOTH);
  capng_update(CAPNG_ADD, CAPNG_EFFECTIVE|CAPNG_PERMITTED, CAP_SYS_NICE);
  capng_apply(CAPNG_SELECT_BOTH);
```
