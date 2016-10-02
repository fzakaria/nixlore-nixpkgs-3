From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus does not work with any toolkit
Date: Sun, 02 Oct 2016 08:33:57 +0000
Message-ID: <19134.c250960281@nixpkgs.nixlore.dev>
In-Reply-To: <19134@nixpkgs.nixlore.dev>
References: <19134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19134#issuecomment-250960281
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's better to add `--cache=refresh` to a wrapper around `ibus-daemon`. Some environments don't even call things from XDG autostart and prefer running ibus-daemon directly (desktop manager-less custom sessions). This way we would consistently clean cache in any possible usecase.
