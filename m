From: "archer-65" <archer-65@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongoc_2: init at 2.6.1
Date: Mon, 20 Apr 2026 20:29:41 +0000
Message-ID: <411219.c4284075021@nixpkgs.nixlore.dev>
In-Reply-To: <411219@nixpkgs.nixlore.dev>
References: <411219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411219#issuecomment-4284075021
X-GitHub-Login: archer-65
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260420202941.c33ilmn19Ywi-c4oKPIAkZj1GyykBBctZwmf2g3mUPI@z>

Packages that fail to build with v2 are:
- libmongocrypt => [from version 1.16.0](from https://github.com/mongodb/libmongocrypt/blob/f78ca9f6e6595fa7dc57cccbf0db08874ef707ae/CHANGELOG.md#1160) can use v2
- mongocxx => 4.1 needs v2 (check https://github.com/NixOS/nixpkgs/pull/411219#issuecomment-3039228049)
- n8n => depends on libmongocrypt
- open5gs => the codebase seems to depend on v1
- polymake => the codebase seems to depend on v1

Packages that build with v2 are:
- collectd
- rsyslog
- syslogng
- syslogng.man

So, when this PR is finally merged:
- Update libmongocrypt to depend on v2, n8n should build as well
- Update mongocxx to depend on v2
- Switch default version from v1 to v2. [No further releases of v1 are planned](https://github.com/mongodb/mongo-c-driver/releases/tag/1.30.8)
