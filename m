From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/proxychains: fix random chain configuration
Date: Sun, 27 Dec 2026 16:19:41 +0000
Message-ID: <560160.c8124840538@nixpkgs.nixlore.dev>
In-Reply-To: <560160@nixpkgs.nixlore.dev>
References: <560160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560160#issuecomment-8124840538
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ye, sorry for the delay and thanks! 

Leaving out the section looks good, I think the assertion can be improved by using implication operator like:

```nix
cfg.chain.length != null -> cfg.chain.type == "random"
```

to make it cleaner and match the assertion message. I.e. not null `chain.length` implies that the `chain.type` must be `random`.
