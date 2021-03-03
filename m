From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: awscli reads in the environment's PYTHONPATH (it should ignore it to avoid issues when you have PYTHONPATH set inside a nix-shell)
Date: Wed, 03 Mar 2021 08:23:59 +0000
Message-ID: <47900.c789532397@nixpkgs.nixlore.dev>
In-Reply-To: <47900@nixpkgs.nixlore.dev>
References: <47900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47900#issuecomment-789532397
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Encountered this as well. I use this in my `buildInputs` (effectively same as the above wrapper thing):

```nix
(awscli2.overrideAttrs (old: {
  makeWrapperArgs = (old.makeWrapperArgs or []) ++ ["--unset" "PYTHONPATH"];
}))
```
