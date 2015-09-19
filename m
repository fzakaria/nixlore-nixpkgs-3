From: "pikeas" <pikeas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install nix on Darwin
Date: Sat, 19 Sep 2015 05:07:19 +0000
Message-ID: <9215.c141620513@nixpkgs.nixlore.dev>
In-Reply-To: <9215@nixpkgs.nixlore.dev>
References: <9215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9215#issuecomment-141620513
X-GitHub-Login: pikeas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried with the latest Nix, still failing, this time with a helpful error message. The error leads back to this bit of code:

```
($url, $filename) = `cd $tmpdir && $Nix::Config::curl --silent --write-out '%{url_effective}\n%{filename_effective}' -L '$url' -O`;
chomp $url;
die "$0: unable to check ‘$url’\n" if $? != 0;
```

I haven't written Perl in about 10 years, but this looks like a simple curl? If I curl `https://nixos.org/channels/nixpkgs-unstable` directly, there's no error, so it looks like an issue with what Nix::Config::curl is doing?

I'm running standard OS X 10.10.5 on a recent Macbook Pro, and I'm installing Nix the normal way. I don't think I'm doing anything strange, so is Nix really broken by default on OS X...?
