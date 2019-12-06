From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: drop perl dependency
Date: Fri, 06 Dec 2019 10:43:25 +0000
Message-ID: <74789.c562524225@nixpkgs.nixlore.dev>
In-Reply-To: <74789@nixpkgs.nixlore.dev>
References: <74789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74789#issuecomment-562524225
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Old closure size: 82.9M
New closure size: 33.6M

New one is faster but it probably hardly matters:

Old:
```
$ time command-not-found sqlite3
0.03s user 0.00s system 98% cpu 0.034 total
```

New:
```
$ time command-not-found sqlite3
0.00s user 0.00s system 87% cpu 0.004 total
```

The C++ program is now +28 lines longer.

Does this looks fine now?
