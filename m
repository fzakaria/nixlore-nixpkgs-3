From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix e18 cpufreq module: set setuid to freqset
Date: Sat, 26 Jul 2014 12:17:15 +0000
Message-ID: <3369.c50232543@nixpkgs.nixlore.dev>
In-Reply-To: <3369@nixpkgs.nixlore.dev>
References: <3369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3369#issuecomment-50232543
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

$CPUFREQ_DIRPATH is inside package.
This line:
ln -sv /var/setuid-wrappers/e18_freqset $CPUFREQ_DIRPATH/freqset
creates non existant link to $CPUFREQ_DIRPATH/freqset which is later completed by setuidPrograms
this is the hack but it works, I do not like it either but it works.

When would you create link from /var/setuid-wrappers/e18_freqset IN TO package if not in the installPhase of the package?

Again, I could override postInstall inside module but then there is half of installment in the package and half in the module file.

Tell me how would you fix it, do not make me chase answers, pretty please :>
