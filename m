From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i3status-rust: Potentially missing optional dependencies
Date: Sat, 28 Mar 2020 10:52:35 +0000
Message-ID: <79140.c605430564@nixpkgs.nixlore.dev>
In-Reply-To: <79140@nixpkgs.nixlore.dev>
References: <79140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79140#issuecomment-605430564
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd add `sysfsutils` by default, its closure size is ~32M, which won't matter much on a graphical system. For optional deps with larger closures we can always add a `withXSupport` flag.

Fonts still have to be added to the system as for every other application, I don't think we have to mention that specifically.
