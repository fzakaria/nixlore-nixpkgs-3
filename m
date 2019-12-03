From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli: remove unnecessary override on python prompt_toolkit
Date: Tue, 03 Dec 2019 03:52:39 +0000
Message-ID: <74891.c560986798@nixpkgs.nixlore.dev>
In-Reply-To: <74891@nixpkgs.nixlore.dev>
References: <74891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74891#issuecomment-560986798
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this does not change the hash of the package:

```
λ brh nixpkgs →  git checkout master
λ brh nixpkgs →  nix-build -A awscli
/nix/store/zzvsdn9irj0g011klja1hdjnibk4278w-awscli-1.16.266

λ brh nixpkgs →  git checkout fix/awscli-prompt-toolkit
λ brh nixpkgs →  nix-build -A awscli
/nix/store/zzvsdn9irj0g011klja1hdjnibk4278w-awscli-1.16.266
```

so it should just be a no-op cleanup of an unnecessary override.

CC @jonringer @FRidh
