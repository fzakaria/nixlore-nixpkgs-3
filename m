From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] odpic: init at 2.3.2
Date: Mon, 04 Jun 2018 19:47:23 +0000
Message-ID: <41354.c394476081@nixpkgs.nixlore.dev>
In-Reply-To: <41354@nixpkgs.nixlore.dev>
References: <41354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41354#issuecomment-394476081
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overriding rpath is also possible, and probably cleaner than maintaining a patch in nixpkgs. Agreed :-)

Since https://github.com/oracle/python-cx_Oracle/commit/9baa55b3bffaa1d79c443dd0f7db16162a22cb93, it's possible to build `cx_oracle` with an external odpic library, so I updated my drv accordingly to use the new odpi drv:

https://github.com/flokli/nixpkgs/commit/cx_oracle-odpi-c

Could you cherry-pick that on top of your PR?
