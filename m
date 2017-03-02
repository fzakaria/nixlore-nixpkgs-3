From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add service for glances
Date: Thu, 02 Mar 2017 14:20:50 +0000
Message-ID: <23266.c283665415@nixpkgs.nixlore.dev>
In-Reply-To: <23266@nixpkgs.nixlore.dev>
References: <23266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23266#issuecomment-283665415
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

The service has options to enable or disable many capabilities of glances. However, some of them only makes sense if `glances` has the proper support, and this is not always true since it has many optional dependencies. For instance, `python*Packages.glances`'s `propagatedBuildInputs` argument do not have `python*Packages.docker`, but the `disable-docker` option make it look that it could be enabled by default.

Maybe the options should be limited to the ones that only change something?
