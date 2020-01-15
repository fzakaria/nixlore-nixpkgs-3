From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httpie: 1.0.3 -> 2.0.0
Date: Wed, 15 Jan 2020 15:55:32 +0000
Message-ID: <77722.c574724404@nixpkgs.nixlore.dev>
In-Reply-To: <77722@nixpkgs.nixlore.dev>
References: <77722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77722#issuecomment-574724404
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it work if you add docutils to checkInputs?

No. I think it's because python's path is hardcoded:
https://github.com/jakubroztocil/httpie/blob/a7e52287129a8f61826b9c1e6b4c61ab11861b1f/tests/test_docs.py#L42-L51

I added a patch to fix that but for some reason the test doesn't fail if I remove `export PATH=${docutils}/bin:$PATH`.
