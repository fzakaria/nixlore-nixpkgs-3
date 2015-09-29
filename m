From: "Nekroze" <Nekroze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker service not starting with ZFS storage driver.
Date: Tue, 29 Sep 2015 06:30:00 +0000
Message-ID: <10127.c143958253@nixpkgs.nixlore.dev>
In-Reply-To: <10127@nixpkgs.nixlore.dev>
References: <10127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10127#issuecomment-143958253
X-GitHub-Login: Nekroze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did end playing around with this more and noticed that I can successfully start the docker daemon so long as I use the command in the systemd file in a shell as root. however systemd executing the same thing fails and causes the error. Oddly enough I am now getting a different error from the systemd service, the one that shows that docker is capable of using the specified storage driver but that something else went wrong.

```
Error starting daemon: error initializing graphdriver: prerequisites for driver not satisfied (wrong filesystem?)
```

The part that is confusing me, and I think the crux of the issue, is that I can start the daemon in a shell as root but systemd can't.
