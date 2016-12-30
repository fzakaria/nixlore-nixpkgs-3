From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Riemann-tools service could use more options
Date: Fri, 30 Dec 2016 10:24:06 +0000
Message-ID: <21506.c269755440@nixpkgs.nixlore.dev>
In-Reply-To: <21506@nixpkgs.nixlore.dev>
References: <21506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21506#issuecomment-269755440
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally I feel having an "extraOptions" option, of (type listOf str) is fine. (Although a dedicated "port" option seems OK.)

My reasoning:

1) Programs change. Keeping NixOS options up-to-date is more work. (And annoying if you're testing out some new/old version with incompatible interface and the NixOS module insists on passing options that the program doesn't accept.
2) "man configuration.nix" is crowded enough as is. I think each "service.*" should have its own manpage, but until that happens, no need to bloat it more.
