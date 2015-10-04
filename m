From: "umazalakain" <umazalakain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission service: `mkdir -p` and `chmod` the download and incomplete dirs provided by users
Date: Sun, 04 Oct 2015 19:27:52 +0000
Message-ID: <10158.c145379825@nixpkgs.nixlore.dev>
In-Reply-To: <10158@nixpkgs.nixlore.dev>
References: <10158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10158#issuecomment-145379825
X-GitHub-Login: umazalakain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have manually tested it by setting `services.transmission.settings` to the following values:
- `{}`
- `{download-dir = "/tmp/something";}`
- `{incomplete-dir = "/tmp/something";}`
- `{encryption = 1;}`

All of them derive in `download-dir` and `incomplete-dir` being set to their default value unless otherwise specified. From that I understand that one of those magic attribute map merges is happening.

Apart from checking the end result (which seems to indicate that, effectively, it works), how can I debug the build of a derivation and output that `cfg.settings ? download-dir`?
