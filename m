From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reproducible builds: GZIP timestamps
Date: Tue, 02 Jun 2020 18:36:57 +0000
Message-ID: <86348.c637733606@nixpkgs.nixlore.dev>
In-Reply-To: <86348@nixpkgs.nixlore.dev>
References: <86348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86348#issuecomment-637733606
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would expect most uses of gzip to happen in Makefiles/Autotools scripts so alias would not help there. Meson [no longer](https://mesonbuild.com/Release-notes-for-0-49-0.html#manpages-are-no-longer-compressed-implicitly) compresses manpages so the problem should not be there.

How frequent is that actually? Maybe it would be best to patch the individual projects (and upstream the changes).
