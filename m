From: "pvgoran" <pvgoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sslh: don't run as nogroup
Date: Sun, 01 Mar 2020 11:06:51 +0000
Message-ID: <81297.c593084174@nixpkgs.nixlore.dev>
In-Reply-To: <81297@nixpkgs.nixlore.dev>
References: <81297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81297#issuecomment-593084174
X-GitHub-Login: pvgoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing random review.

After loading the updated module, the service `sslh` seems to work as expected: I'm able to connect to SSH via port 443. Also, I can see that the service now runs under group `sslh`:

```
> pgrep sslh | xargs ps -o user,group
USER     GROUP
sslh     sslh
sslh     sslh
```
