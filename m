From: "ottidmes" <ottidmes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allow extending lib with an overlay
Date: Mon, 10 Dec 2018 20:34:28 +0000
Message-ID: <51797.c445962621@nixpkgs.nixlore.dev>
In-Reply-To: <51797@nixpkgs.nixlore.dev>
References: <51797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51797#issuecomment-445962621
X-GitHub-Login: ottidmes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this is a breaking change for those who want purity in NixOS configurations.

[It already is impure at that point in the code.](https://github.com/NixOS/nixpkgs/blob/64b514c97108b849004d529c35f625a76734176e/nixos/lib/eval-config.nix#L30) Although that does not invalidate the argument of it making it less pure.

> This is achievable through NixOS configuration by making NixOS evaluate configuration twice as mentioned, once for determining lib using a fixed lib and once more for the final configuration. I'd like to hear someone else's opinion on this.

Personally I would find that out of the question, it should not require having to evaluate twice, than your own initial arguments apply and I would be making those same arguments back to you.

Thank you for your feedback, by writing this response I realized that I could probably use the very impurity I referenced to, to make it work the way I want, without effecting others. It would only require one minor change in `lib/modules.nix` that should be harmless. I will be making another force push when I tested this idea.
