From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stack (haskell tool) docker fails on nixos
Date: Fri, 27 Jul 2018 08:56:45 +0000
Message-ID: <44120.c408357096@nixpkgs.nixlore.dev>
In-Reply-To: <44120@nixpkgs.nixlore.dev>
References: <44120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44120#issuecomment-408357096
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you think it may be a good idea to set this value by default on the stack provided in nixpkgs?

@guibou That seems legit indeed, except that this must be done in such a way that it doesn't override whichever value is set in the `stack.yaml` since the option can take other values (so we can't do that by just wrapping the executable, but we probably have to patch the source to change the default)
