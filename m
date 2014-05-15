From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: General fixupPhase patchShebangs strategy is in conflict with OS X (and BSD flavor) for wrapped interpreter
Date: Thu, 15 May 2014 21:17:00 +0000
Message-ID: <2146.c43266209@nixpkgs.nixlore.dev>
In-Reply-To: <2146@nixpkgs.nixlore.dev>
References: <2146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2146#issuecomment-43266209
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see why we need to provide something "lighter" than `env`. If a script uses `env` then I think it's the easiest solution to just let it continue using `env` (and just fix it to use absolute paths). Then we have _one_ way of patching shebangs on all systems that work and don't introduce any new problems, like the current situation we have where patchShebangs sometimes have to bail out.
