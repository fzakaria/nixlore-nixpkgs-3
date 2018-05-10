From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add pythonPackages.outcome, pythonPackages.trio
Date: Thu, 10 May 2018 20:19:21 +0000
Message-ID: <40191.c388173167@nixpkgs.nixlore.dev>
In-Reply-To: <40191@nixpkgs.nixlore.dev>
References: <40191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40191#issuecomment-388173167
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, that's fixed now.

The next issue is that the "outcome" package has a test dependency on "trio", and "trio" has a normal dependency on "trio". Is there any way to resolve this without disabling tests? Maybe run test it in a joint environment? I also filed an issue upstream about it: https://github.com/python-trio/outcome/issues/12

Furthermore, even if I disable tests for outcome, the trio tests also then fail with a cryptic message about pytest.config. (in next comment)
