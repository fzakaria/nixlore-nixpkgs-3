From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: Fix the license (unfree)
Date: Mon, 13 Apr 2020 10:05:47 +0000
Message-ID: <85084.c612838176@nixpkgs.nixlore.dev>
In-Reply-To: <85084@nixpkgs.nixlore.dev>
References: <85084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85084#issuecomment-612838176
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, are we certain that applies to the things distributed in the derivation and not just the things that are downloaded after accepting the license?

I'm not that familiar with the Android Studio licencing, but that's definitely what `NOTICE.txt` tells us.
The additional downloads are covered by the (also unfree) [Android SDK license](https://developer.android.com/studio/terms).

> IIRC the build is fairly significant, so if it's to keep the core build free that would be optimal

We don't build Android Studio from source (if we did this the result would most likely be open-source without the proprietary extras). Therefore this shouldn't really affect build times at all (apart from possibly differing server bandwidths, but this shouldn't make a noticeable difference).
