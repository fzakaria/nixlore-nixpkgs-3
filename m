From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evolution-ews missing, needed for exchange support
Date: Thu, 03 Mar 2016 02:10:42 +0000
Message-ID: <12847.c191541758@nixpkgs.nixlore.dev>
In-Reply-To: <12847@nixpkgs.nixlore.dev>
References: <12847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12847#issuecomment-191541758
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's `XDG_DATA_DIRS`, at least if I'm understanding that correctly.  I didn't know which dir under the evolution-ews store path should be added to that env. var, so I just added all of them, like this:

```
export XDG_DATA_DIRS=${XDG_DATA_DIRS}:$(find /nix/store/k4asxzcl0xw5148g97217gvdn0kqfvp3-evolution-ews-3.18.4/ -type d | grep -v /locale | tr '\n' ':')
evolution
```

... and still no "exchange" entry in the account setup dropdown.

I had `journalctl -f` running while I did this, and didn't see anything informative there or on stdout or stderr.

(I also tried making a copy of the `/nix/store/kxs9f1gj4ybvcmjjnxy5fswvk8dbchkg-evolution-3.18.4/bin/evolution` bash script and pasting in the new `XDG_DATA_DIRS` entries; that also didn't work.)
