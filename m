From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] you-get: init at 0.4.390
Date: Mon, 02 May 2016 05:40:17 +0000
Message-ID: <15150.c216108405@nixpkgs.nixlore.dev>
In-Reply-To: <15150@nixpkgs.nixlore.dev>
References: <15150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15150#issuecomment-216108405
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package seems to have an optional run-time dependency on ffmpeg. If you wanted to ensure that it's present, you could generate a wrapper for the you-get executable. I feel that as long as the app can resolve the dependency from PATH, if the user has installed it, then a wrapper is unnecessary --- crashing due to unmet optional dependencies is okay as far as I'm concerned, but you may feel differently.
