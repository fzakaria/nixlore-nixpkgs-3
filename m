From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spdlog: 1.3.1 -> 1.4.2
Date: Thu, 24 Oct 2019 14:16:32 +0000
Message-ID: <71876.r306609475@nixpkgs.nixlore.dev>
In-Reply-To: <71876@nixpkgs.nixlore.dev>
References: <71876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71876#pullrequestreview-306609475
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nix-review pr 71876` [1](https://github.com/Mic92/nix-review)

  3 package were build:
- nheko (spdlog_1)
  - spdlog (spdlog_1)
  - waybar (spdlog_1)

---

Just a slight issue in `spdlog` :
```console
  Manually-specified variables were not used by the project:
    SPDLOG_BUILD_EXAMPLES
[...]
[ 34%] Built target example
```
The actual option is `SPDLOG_BUILD_EXAMPLE` -> fixing this
