From: "j-hao" <j-hao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux on build failure darwin
Date: Thu, 21 Jul 2016 02:27:13 +0000
Message-ID: <17092.c234139607@nixpkgs.nixlore.dev>
In-Reply-To: <17092@nixpkgs.nixlore.dev>
References: <17092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17092#issuecomment-234139607
X-GitHub-Login: j-hao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

change output order works for me:

```
outputs = [ "bin" "out" "man" ];
```

or change propagatedBuildOutputs like https://github.com/NixOS/nixpkgs/blob/3748cdc791b990ab6df6ee9f66f457f10cd5c949/pkgs/tools/system/awstats/default.nix#L18
