From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wofi: fixes bad patch hash
Date: Sat, 28 Mar 2020 23:13:09 +0000
Message-ID: <83535.c605532037@nixpkgs.nixlore.dev>
In-Reply-To: <83535@nixpkgs.nixlore.dev>
References: <83535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83535#issuecomment-605532037
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have to say that I'm not sure. I believe I could have done the mistake, indeed.

If you check the previous PR i switched from `fetchurl` to `fetchpatch` at some point, and I believe I kept the same hash. I was building on my system without any issue and I was not aware of this implementation detail. I'm really wondering why it was building (and still builds) on my computer ? I've tried on another computer, and it doesn't work indeed. Is there some kind of cache that uses only the hash to retrieve it ? Is there something I can do to avoid this mistake in the future ?
