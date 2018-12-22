From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Application launcher menu is not updated
Date: Sat, 22 Dec 2018 12:05:11 +0000
Message-ID: <20776.c449565544@nixpkgs.nixlore.dev>
In-Reply-To: <20776@nixpkgs.nixlore.dev>
References: <20776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20776#issuecomment-449565544
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment, we call `kbuildsycoca5` from somewhere early in the login script, but it sounds like that does not correctly invalidate the cache. We should just delete `$HOME/.cache/ksycoca5_*` and let the cache be regenerated as-needed.
