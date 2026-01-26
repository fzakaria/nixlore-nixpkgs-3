From: "cortices" <cortices@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: K3b doesn't work
Date: Mon, 26 Jan 2026 08:50:32 +0000
Message-ID: <19154.c3798486686@nixpkgs.nixlore.dev>
In-Reply-To: <19154@nixpkgs.nixlore.dev>
References: <19154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19154#issuecomment-3798486686
X-GitHub-Login: cortices
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to work around this issue with Brasero (also has permissions issues, and running as root actually makes it worse, it doesn't detect the drive at all).

I added cdrtools to systemPackages.

I then used brasero to write a .cue & .bin image file to filesystem.
Then I manually ran this command to write it:
```
$ sudo cdrecord dev=/dev/sr0 -audio cuefile=brasero.cue
```

This succeeded in writing the disc, but it was inconvenient.
