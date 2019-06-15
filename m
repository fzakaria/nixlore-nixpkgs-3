From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sagemath8.6 inotebook cannot load jmol
Date: Sat, 15 Jun 2019 12:02:41 +0000
Message-ID: <62736.c502360870@nixpkgs.nixlore.dev>
In-Reply-To: <62736@nixpkgs.nixlore.dev>
References: <62736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62736#issuecomment-502360870
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently the legacy sage notebook has some [special handling](https://github.com/sagemath/sagenb/search?q=jmol&unscoped_q=jmol) for jmol, which probably needs patching (probably tries to run a java applet in the browser? I have no experience with such things).

However since that [notebook is deprecated](https://trac.sagemath.org/ticket/25837) and [jmol is out of favor too](https://trac.sagemath.org/ticket/22408), I'm not willing to invest much time into fixing this. I'll support you if you try to fix it yourself, but I suggest you try using the ipython notebook and threejs instead.
