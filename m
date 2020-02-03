From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vvvvvv: init at 2.3-git-2020-11-22
Date: Mon, 03 Feb 2020 06:39:45 +0000
Message-ID: <79068.c581262055@nixpkgs.nixlore.dev>
In-Reply-To: <79068@nixpkgs.nixlore.dev>
References: <79068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79068#issuecomment-581262055
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That problem (with the Make and Play edition using the same zip file) already exists:

```
nix-env -iA nixpkgs.vvvvvv      # Fetches the data.zip for you
nix-env -iA nixpkgs.vvvvvvFull  # Uses the data.zip fetched in the previous step
```

The obvious solution is either not to fetch the data.zip in either case, or somehow change the hash of the data.zip file.
