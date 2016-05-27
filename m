From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: propagate dependency on pcre
Date: Fri, 27 May 2016 22:07:05 +0000
Message-ID: <15046.c222263655@nixpkgs.nixlore.dev>
In-Reply-To: <15046@nixpkgs.nixlore.dev>
References: <15046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15046#issuecomment-222263655
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And I think it's because of this line: https://github.com/Kitware/CMake/blob/d08281094948eaefb495040f4a7bb45cba17a5a7/Modules/FindPkgConfig.cmake#L119

Looks like `pkg-config --static` is invoked even when doing a dynamic only build. And using `--static` indeed results in an error about pcre.

So looks like if we ever want to support static linking we still need to use `propagatedBuildInputs` unfortunately.
