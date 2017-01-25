From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proper way of creating a hook for network devices?
Date: Wed, 25 Jan 2017 08:36:23 +0000
Message-ID: <21920.c275048954@nixpkgs.nixlore.dev>
In-Reply-To: <21920@nixpkgs.nixlore.dev>
References: <21920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21920#issuecomment-275048954
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you can also leave the scripts where they are and use:

```
overrideNameserversScript = writeScript "02overridedns" (builtins.readFile "/path/to/script");
```

The problem is that your script get copied to nix store without the executable flag set.
