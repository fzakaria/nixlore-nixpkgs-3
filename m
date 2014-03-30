From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] Windows/OS X cross builds generalization and cleanup.
Date: Sun, 30 Mar 2014 20:49:52 +0000
Message-ID: <1928.c39039197@nixpkgs.nixlore.dev>
In-Reply-To: <1928@nixpkgs.nixlore.dev>
References: <1928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1928#issuecomment-39039197
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool, thanks for reviewing/testing, for Darwin I'm currently using:

``` nix
crossSystem = {
  config = "x86_64-apple-darwin13";
  arch = "x86_64";
  libc = "libSystem";
  platform = {};
  osxMinVersion = "10.7";
  openssl.system = "darwin64-x86_64-cc";
}
```
