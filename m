From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IBus input methods having no effect in GTK2
Date: Mon, 11 Jan 2016 21:54:01 +0000
Message-ID: <11558.c170702789@nixpkgs.nixlore.dev>
In-Reply-To: <11558@nixpkgs.nixlore.dev>
References: <11558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11558#issuecomment-170702789
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IBus has miraculously started working in Firefox and nothing else using GTK2. I took a look at things, and it could well be a `glib` mismatch causing problems. Using `nix-store -q --requisites`, I found the following:

```
executable                | glib package
--------------------------|-------------
ibus                      | 6qbv9vdygxwzwhcbw1kimd76vhl6hiv6-glib-2.46.2
firefox (working)         | 6qbv9vdygxwzwhcbw1kimd76vhl6hiv6-glib-2.46.2
thunderbird (not working) | zy7xi64lsmnx0i0d0h8qgqigs4m85crc-glib-2.44.1
terminator (not working)  | k70hhnsrz47la5201gwfnqn9g357avza-glib-2.44.0
```

After doing that table, I reïnstalled thunderbird. That made it use the `6qbv...-glib-2.46.2` package, and IBus indeed started working in it.

I think I understand why this happens, and keeping up with unstable releases probably exacerbates the issue. Ideally, it shouldn't happen, but I don't think Nix has any way to fix it (almost by design). It may have to be part of the `ibus` installation instructions to reïnstall any applications in which it doesn't work.
