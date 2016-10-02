From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Bundler env bins
Date: Sun, 02 Oct 2016 23:56:07 +0000
Message-ID: <19180.c251004951@nixpkgs.nixlore.dev>
In-Reply-To: <19180@nixpkgs.nixlore.dev>
References: <19180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19180#issuecomment-251004951
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you're right about wrapping the bundler with a derivation (EDIT: Or add the gem bin dir to the PATH in the wrapper?). I got a couple of failures to deal with:

```
error: build of ‘/nix/store/92fanz18fqnb2nd9lrjbd0dlcpfmxyll-adapta-gtk-theme-3.21.3.68.drv’, ‘/nix/store/ihsm3w481k0h8labldqh423g95iq4fw8-consul-ui-0.7.0.drv’, ‘/nix/store/lxwz96g92mj5diksi5kknx0m3jljyg2i-sup-0.22.1.drv’ failed
```

Regarding the gemdir I took an alternate approach. I think in some cases it could be useful to have the gemset in a different folder for example.
