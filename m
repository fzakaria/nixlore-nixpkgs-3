From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SageMath 8.4 returns, in notebook interface, "Error typesetting mathematics" when one attempts to plot with Matplotlib
Date: Sat, 01 Dec 2018 19:45:36 +0000
Message-ID: <51326.c443453132@nixpkgs.nixlore.dev>
In-Reply-To: <51326@nixpkgs.nixlore.dev>
References: <51326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51326#issuecomment-443453132
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in https://github.com/NixOS/nixpkgs/pull/51337. The issue was that `mathjax` ("javascript latex") was symlinked to the wrong location and the old sage notebook couldn't find it.
