From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf4: Disable some flaky tests
Date: Mon, 30 Sep 2019 20:27:54 +0000
Message-ID: <70080.c536737214@nixpkgs.nixlore.dev>
In-Reply-To: <70080@nixpkgs.nixlore.dev>
References: <70080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70080#issuecomment-536737214
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh. That was very unobservant from me. I didn't properly check that since I initially disabled these tests on all platforms the isDarwin check snuck in.
I'm a little wondering about #61059 however. While it states that it "fixes tests on some machines" in reality that particular commit only enabled some tests on linux.
I just became aware yesterday that somebody on discourse had trouble building gdal: https://discourse.nixos.org/t/problem-to-install-hdf5-gdal/4203
on 19.03 because of some flaky tests. I would prefer to disable these tests unconditionally on all platforms if they are flaky for whatever reason. What do you suggest in this case @veprbl?
