From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evaluation error is blocking jobsets
Date: Sun, 29 Mar 2020 09:33:01 +0000
Message-ID: <83647.c605609356@nixpkgs.nixlore.dev>
In-Reply-To: <83647@nixpkgs.nixlore.dev>
References: <83647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83647#issuecomment-605609356
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to reproduce any error locally (without hydra).  I did an experiment on unstable-small jobset: the last successful evaluation is on 05f0934, so I forced it to re-try with the same commit and it failed with
```
hydra-eval-jobs returned exit code 1:
error: unexpected EOF reading a line
```

On the other hand, 19.09 seems unaffected :man_shrugging:  this seems just hard when the real errors get hidden.
