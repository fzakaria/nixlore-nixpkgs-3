From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding a deprecated notice to libgnome-keyring-X to the "Long description"
Date: Sat, 19 May 2018 12:57:34 +0000
Message-ID: <40764.c390403286@nixpkgs.nixlore.dev>
In-Reply-To: <40764@nixpkgs.nixlore.dev>
References: <40764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40764#issuecomment-390403286
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What would be the point? Users should not really install libraries, so it will only be used as a dependency of some package that needs it. Well, there were some packages that had `libgnome-keyring` in `buildInputs`, even though they were already ported to `libsecret`, but that is orthogonal issue of maintainers not reading changelogs. 

Rather than updating the description, we should check that packages that declare dependency on `libgnome-keyring` really need it, and either correct the dependencies, or request the port upstream (e.g. [lifferea](https://github.com/lwindolf/liferea/issues/436)).
