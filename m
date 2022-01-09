From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ping6: raw socket: Operation not permitted
Date: Sun, 09 Jan 2022 11:06:03 +0000
Message-ID: <85345.c1008276255@nixpkgs.nixlore.dev>
In-Reply-To: <85345@nixpkgs.nixlore.dev>
References: <85345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85345#issuecomment-1008276255
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@est31 I don't see anything happening here unless you cc additional people (but not randomly and not too many!). It might also help to research what other distros are doing (maybe there's a dominant pattern?).

Maybe cc @flokli @Mic92 @fpletz? If you have time and interest the current status/questions should be (IIRC):
- Should we suid `ping6` from `inetutils` (we currently only suid `ping` which comes from `iputils` and supports IPv6)?
  - Personally I'm not too keen on this option as `ping6` comes from a different package than `ping` which makes things inconsistent.
- Should the `iputils` package provide `ping6`?
- Should we just do nothing here (technically everything is fine / works as expected)?
- Should we stop providing `ping` and `ping6` via `inetutils` (since `iputils` provides more modern variants)?
  - (Personal note: I'm not sure if there's really a big need for `ping6` (there's no `ping4` for legacy IP either).)
