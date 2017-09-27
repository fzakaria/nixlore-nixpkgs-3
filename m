From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libredirect on non-NixOS
Date: Wed, 27 Sep 2017 14:15:57 +0000
Message-ID: <29064.c332535493@nixpkgs.nixlore.dev>
In-Reply-To: <29064@nixpkgs.nixlore.dev>
References: <29064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29064#issuecomment-332535493
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested and `unsetenv("LD_PRELOAD");` does not work reliable: https://stackoverflow.com/questions/3275015/ld-preload-affects-new-child-even-after-unsetenvld-preload
Maybe wrapping `exec` and do the cleanup should work.
