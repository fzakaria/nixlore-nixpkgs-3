From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm has cmake in its runtime closure
Date: Mon, 20 Mar 2017 16:42:48 +0000
Message-ID: <24126.c287820177@nixpkgs.nixlore.dev>
In-Reply-To: <24126@nixpkgs.nixlore.dev>
References: <24126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24126#issuecomment-287820177
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Automatically adding everything with a share directory to the wrapper seems pretty drastic BTW.

KDE upstream is slightly careless about implicit runtime dependencies. I spent hours trying to figure out which runtime dependencies needed to be in `XDG_DATA_DIRS`. By the way, you have to guess at this because SDDM doesn't log error messages. 🙄 

Could we drop `extra-cmake-modules`? Probably. Can I answer that question for any of the other dependencies? Not a chance. So I nuked it from orbit. Guessing the correct `XDG_DATA_DIRS` setting would be a good project for a first-time contributor with a lot of free time.

At the moment, I'm trying to get rid of `makeQtWrapper` entirely. This problem may go away as a happy accident, but that won't help this release. I'm open to other suggestions.
