From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-bootstrap-tools: add libssp to allow stack protector to work
Date: Sun, 08 Mar 2020 16:10:38 +0000
Message-ID: <80497.c596221940@nixpkgs.nixlore.dev>
In-Reply-To: <80497@nixpkgs.nixlore.dev>
References: <80497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80497#issuecomment-596221940
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also it's unclear to me how to choose between `*.a` and `*.so` for bootGCC libs; static ones seem safer if they work, with respect to the risk of retaining references when using the resulting boodstrap tools... so +1 for choosing that here.

I originally tried adding the .so, and it resulted in a reference to the bootstrap tools. From what I can tell, GCC normally prefers the static library anyway, even if both are available.
