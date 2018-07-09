From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] virtualbox: 5.2.8 -> 5.2.12 (18.03)
Date: Mon, 09 Jul 2018 23:27:30 +0000
Message-ID: <43237.c403651092@nixpkgs.nixlore.dev>
In-Reply-To: <43237@nixpkgs.nixlore.dev>
References: <43237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43237#issuecomment-403651092
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, it's reporting an assertion failure in `closure-info.nix:11`, which upon inspection is this:

```nix
assert builtins.langVersion >= 5;
```

So I'd guess the ofborg builder needs a Nix update or something? :)
