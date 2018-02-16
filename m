From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker basics don't work on 17.09
Date: Fri, 16 Feb 2018 23:27:39 +0000
Message-ID: <34978.c366388123@nixpkgs.nixlore.dev>
In-Reply-To: <34978@nixpkgs.nixlore.dev>
References: <34978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34978#issuecomment-366388123
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using docker on my work machine without any problems, this looks like normal behaviour given the commands you are running. This command will probably do what you're expecting.
```
docker run -it ubuntu_test_box
```

If you don't want the container to just exit and you run bash you'll want to tell docker to attach stdin, otherwise bash will just exit. Similarly you'll want to use `-t` for interactive use, bash isn't very usable without a tty.
```
$ docker run --help
...
  -i, --interactive                    Keep STDIN open even if not attached
  -t, --tty                            Allocate a pseudo-TTY
```
