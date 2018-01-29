From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa_drivers_glvnd: init
Date: Mon, 29 Jan 2018 18:31:49 +0000
Message-ID: <34282.c361340817@nixpkgs.nixlore.dev>
In-Reply-To: <34282@nixpkgs.nixlore.dev>
References: <34282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34282#issuecomment-361340817
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue with NVidia with glvnd but no optimus is related to this logic here:

* https://github.com/NixOS/nixpkgs/pull/34282/commits/71ede8a7c1458ccf267f06c0c5876a2f89eaf328#diff-eba4fea93f8708e0012684b9c398b1e3R74

I was able to restore OpenGL by applying this hack of a patch:

* https://github.com/coreyoconnor/nixpkgs/commit/07b037ee9b0024df9285bc582b6aa95de91c7e64
