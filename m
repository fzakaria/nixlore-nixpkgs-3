From: "judah" <judah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell/Stack: terminfo library cannot be built because of missing ncurses
Date: Fri, 21 Jul 2017 19:47:33 +0000
Message-ID: <15995.c317095800@nixpkgs.nixlore.dev>
In-Reply-To: <15995@nixpkgs.nixlore.dev>
References: <15995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15995#issuecomment-317095800
X-GitHub-Login: judah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@asvyazin, can you give more information about what breaks in that setup with `stack build`?  Manually adding a trivial stack.yaml file worked for me (`stack unpack` doesn't provide that automatically):

    $ stack unpack terminfo
    $ cd terminfo-0.4.1.0
    $ vim stack.yaml  # manually create it
    $ cat stack.yaml
    resolver: lts-8.23
    packages:
      - '.'
    $ nix-shell -p gcc -p ncurses
    $ stack build
    # succeeds
    $ stack ghci
    # loads successfully
    > setupTermFromEnv >>= flip runTermOutput (termText "Hello\n")
    Hello
