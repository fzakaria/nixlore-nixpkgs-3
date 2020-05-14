From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] installShellFiles: Enhance installShellCompletion
Date: Thu, 14 May 2020 16:03:29 +0000
Message-ID: <83630.c628731900@nixpkgs.nixlore.dev>
In-Reply-To: <83630@nixpkgs.nixlore.dev>
References: <83630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83630#issuecomment-628731900
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m a bit surprised by the number of rebuilds ofborg shows, grepping for `installShellCompletion` I just see a few dozen uses in all of nixpkgs.
Plus the way stdenv is structured, changing a hook should only change the packages that pull that hook in; maybe a language packageset pulls it in for all of its packages and I missed that.
