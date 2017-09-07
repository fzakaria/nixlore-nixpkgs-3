From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.buildEnv: install out and lib outputs
Date: Thu, 07 Sep 2017 14:43:19 +0000
Message-ID: <29079.c327821289@nixpkgs.nixlore.dev>
In-Reply-To: <29079@nixpkgs.nixlore.dev>
References: <29079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29079#issuecomment-327821289
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With Python libraries we do not use multiple outputs. 

Caffe is not a Python library. How about we stick to the `buildEnv` behaviour, that is, 
```
extraOutputsToInstall ? []
```

What is needed long-term is a "higher-level" `buildEnv` that is aware of how to building Python envs, and Haskell envs, and Perls envs, and ...., all together in one env.
