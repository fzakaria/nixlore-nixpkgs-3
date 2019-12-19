From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoom-us: fix web login
Date: Thu, 19 Dec 2019 22:20:31 +0000
Message-ID: <76056.c567703876@nixpkgs.nixlore.dev>
In-Reply-To: <76056@nixpkgs.nixlore.dev>
References: <76056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76056#issuecomment-567703876
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace thanks a lot for review, didn't know about `placeholder` (wanted it to exist!).

There was a little problem with passing `--run "cd blabla"` into qt wrapper. It splits it into 3 args `--run`, `"cd` and `blabla"` which isn't what I wanted. I was not able to solve it in `wrap-qt-apps-hook.sh`.

And the other problem comes from fact that zoom binaries live in directory, which isn't included into qt wrapper `targetDirs`. Some "custom dirs" qt wrapper arg missing? Dunno
