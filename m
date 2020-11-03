From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam's "Steam Play" feature does not work on NixOS
Date: Tue, 03 Nov 2020 21:36:38 +0000
Message-ID: <45492.c721387073@nixpkgs.nixlore.dev>
In-Reply-To: <45492@nixpkgs.nixlore.dev>
References: <45492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45492#issuecomment-721387073
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS 20.09 I get a much higher file handle limit. This may have been changed by systemd or something, as I don't see anything setting such a value in NixOS (`fs.inotify.max_user_watches` is unrelated by the way, the value of `ulimit -Hn` is `524288` even on systems without X server). Considering the limit was increased by something, I don't think `programs.steam.enable` does need to do it explicitly.

```
$ ulimit -Hn
524288
```
