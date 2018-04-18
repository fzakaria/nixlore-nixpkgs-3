From: "enolan" <enolan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice constant high cpu usage.
Date: Wed, 18 Apr 2018 06:42:33 +0000
Message-ID: <37703.c382279675@nixpkgs.nixlore.dev>
In-Reply-To: <37703@nixpkgs.nixlore.dev>
References: <37703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37703#issuecomment-382279675
X-GitHub-Login: enolan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm, the font problem is the same as of master today @ a5ae3b57314. The DBus error messages are gone though. I looked into it a little more, `SAL_USE_VCLPLUGIN` is for setting the windowing toolkit to get the theme from. See [here](https://wiki.archlinux.org/index.php/LibreOffice). So setting it to `gen` means no theme, and we shouldn't be surprised the fonts are wrong.

I'm not seeing high CPU usage when running LibreOffice, regardless of if I use the wrapper or not. GLib was upgraded from 2.54.3 to 2.56.0 in 0973618e4ec61578de2eaf5531d4be661e4fa20a, which wasn't in the version of nixpkgs @castilma was using when reporting this. So it's possible the original issue is fixed now and we can drop the wrapper. I never saw the problem in the first place though.
