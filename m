From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdcv: 0.4.2 -> 0.5.2
Date: Fri, 10 Nov 2017 18:51:41 +0000
Message-ID: <31493.rc150310818@nixpkgs.nixlore.dev>
In-Reply-To: <31493.patch.46336b6961b7@nixpkgs.nixlore.dev>
References: <31493@nixpkgs.nixlore.dev> <31493.patch.46336b6961b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31493#discussion_r150310818
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sdcv/utils.hpp.patch b/pkgs/applications/misc/sdcv/utils.hpp.patch
> @@ -1,10 +0,0 @@
> ---- a/src/utils.hpp
> -+++ b/src/utils.hpp
> -@@ -2,6 +2,7 @@
> - #define _UTILS_HPP_
> -
> - #include <string>
> -+#include <cstdlib>

I don't see this patch at upstream: https://github.com/Dushistov/sdcv/blob/v0.5.2/src/utils.hpp
It's used on Darwin, and my concern is that dropping this particular patch will break Darwin build. I guess let's wait what Travis CI has to say on that.
