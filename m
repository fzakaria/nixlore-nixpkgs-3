From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: 1.2.1 -> 2.0.0
Date: Sun, 26 Jan 2020 21:38:32 +0000
Message-ID: <76851.c578546023@nixpkgs.nixlore.dev>
In-Reply-To: <76851@nixpkgs.nixlore.dev>
References: <76851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76851#issuecomment-578546023
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can’t block on tensorflow when merging bazel updates

I think we can, and we should. It is a bit frustrating that tensorflow breaks every couple of months (hopefully now with the new release cadence every couple of months) because yet another bazel update was merged without testing tensorflow.

That said, this is a bit of an outlier since this time its actually `tensorflowWithCuda` which fails. I don't think we need to test that on every bazel update, since I think in 99% of the cases it should be fine as long as `tensorflow` works. Since its unfree, I can understand why people wouldn't want to test it.
