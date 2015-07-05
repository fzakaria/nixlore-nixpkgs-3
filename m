From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CONTRIBUTING.md: add some advice about testing (including tarball evaluation)
Date: Sun, 05 Jul 2015 15:21:26 +0000
Message-ID: <8645.c118631924@nixpkgs.nixlore.dev>
In-Reply-To: <8645@nixpkgs.nixlore.dev>
References: <8645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8645#issuecomment-118631924
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Travis script already attempts some variant of this check:

```
    echo "=== Verifying that nixpkgs evaluates..."
    nix-env -f. -qa --json >/dev/null
```

So whatever is the better way can be added to that script once it's decided.
