From: "PsyanticY" <PsyanticY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Is it possible to revive rpm-14.3 alongside rpm-14.4
Date: Fri, 18 May 2018 15:42:17 +0000
Message-ID: <40683.c390247989@nixpkgs.nixlore.dev>
In-Reply-To: <40683@nixpkgs.nixlore.dev>
References: <40683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40683#issuecomment-390247989
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer We basically have an rpm binary that we are "packaging"  (trendmicro deep-security agent ) and it requires that specific header in run-time which is not included in librpm.so.8. Not sure if trendmicro are planning on fixing that cause RedHat families are still using older versions of rpm.
Not sure if that can be considered legitimate reason. But, librpm.so being a shared library, the missing header "could" break other packages.
