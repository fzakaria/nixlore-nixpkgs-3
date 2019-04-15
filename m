From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost 170: init at 1.70.0
Date: Mon, 15 Apr 2019 20:40:31 +0000
Message-ID: <59602.c483409920@nixpkgs.nixlore.dev>
In-Reply-To: <59602@nixpkgs.nixlore.dev>
References: <59602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59602#issuecomment-483409920
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Safe enough since this only adds new top-level attributes for the new version (as is our custom re:boost, for better or for worse :)).

I gave this a go earlier (bumping from 1.69 as default, FWIW) and quickly found unusually high number of failures.

Long story short, I suggest adding something like `++ optional (versionOlder "1.70" version) "--no-cmake-config" ` to `b2Args`, to avoid all the pain.
