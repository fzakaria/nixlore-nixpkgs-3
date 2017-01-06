From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc5 and gcc6 cannot compile static binaries: undefined reference to __memcpy_chk
Date: Fri, 06 Jan 2017 21:01:48 +0000
Message-ID: <21630.c271005033@nixpkgs.nixlore.dev>
In-Reply-To: <21630@nixpkgs.nixlore.dev>
References: <21630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21630#issuecomment-271005033
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be another instance of https://github.com/NixOS/nixpkgs/issues/18995. The cc wrapper expects `hardeningDisable = [ "fortify" ]`. Invoking cc from the cmdline would require you to set `hardeningDisable="fortify"` or somesuch, I think.
