From: "zaynetro" <zaynetro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aspell dictionary
Date: Thu, 13 Feb 2020 11:03:42 +0000
Message-ID: <1000.c585671355@nixpkgs.nixlore.dev>
In-Reply-To: <1000@nixpkgs.nixlore.dev>
References: <1000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1000#issuecomment-585671355
X-GitHub-Login: zaynetro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Everything seems to be working fine in macos.

Instructions on how to get aspell working with a dictionary:
```
# Install aspell
nix-env -i aspell

# Install dictionary
nix-env -f '<nixpkgs>' -iA aspellDicts.en

# Test
echo "hi theree" | aspell -a

# Bonus: search for available dictionaries
nix-env -f '<nixpkgs>' -qaPA aspellDicts
```
