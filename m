From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: Enable make check
Date: Mon, 17 Feb 2014 15:23:52 +0000
Message-ID: <1753.c35290847@nixpkgs.nixlore.dev>
In-Reply-To: <1753@nixpkgs.nixlore.dev>
References: <1753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1753#issuecomment-35290847
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated. Now make check passes. ipv6 tests have been disabled: on my machine I wasn't able to bind to ipv6 addresses. They could be made optional maybe.
We build glib twice, in order to achieve the following:
glib {doCheck=true} -> (smi_bootstrap, dfu_bootstrap) -> glib_bootstrap {doCheck=false}
Hope it's not a problem to build glib twice.
