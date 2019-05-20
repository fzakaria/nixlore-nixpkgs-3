From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_openra:_20181215_->_20190314=E2=80=A6?=
Date: Mon, 20 May 2019 03:44:59 +0000
Message-ID: <61730.c493829556@nixpkgs.nixlore.dev>
In-Reply-To: <61730@nixpkgs.nixlore.dev>
References: <61730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61730#issuecomment-493829556
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There were a few commits where in the man-page make target depended on the 'default' make target, which no longer existed&mdash;you're building one of them. This issue was fixed in OpenRA/OpenRA#16511. Now, man pages need to be built with the `all` make target and installed (i.e. moved to their appropriate locations) with the `install-man-page` target. But, sadly, that won't fix all the build problems recently introduced, as now OpenRA requires the [MSBuild Mono package](https://github.com/mono/msbuild) and Mono 5.10.x or later (preferably 5.12.x or later). Not sure if NixOS presently uses Mono 5.12.x or later, probably does.
