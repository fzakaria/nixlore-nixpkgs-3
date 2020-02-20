From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 20.03
Date: Thu, 20 Feb 2020 13:14:51 +0000
Message-ID: <80379.c589016606@nixpkgs.nixlore.dev>
In-Reply-To: <80379@nixpkgs.nixlore.dev>
References: <80379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80379#issuecomment-589016606
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pytest-timeout` is a real Python module, we shouldn't modify it to behave differently. However, I don't think Nixpkgs tests should depend on it (putting timeouts on tests is pretty much asking for flakiness). Our packages however can depend on `pytest-timeout` mock. I don't think there are that many packages that depend on `pytest-timeout` however, so patching out its usages would work better.
