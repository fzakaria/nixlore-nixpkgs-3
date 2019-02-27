From: "acyuta108" <acyuta108@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Brave browser does not start
Date: Wed, 27 Feb 2019 22:41:25 +0000
Message-ID: <56431.c468060243@nixpkgs.nixlore.dev>
In-Reply-To: <56431@nixpkgs.nixlore.dev>
References: <56431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56431#issuecomment-468060243
X-GitHub-Login: acyuta108
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bam! Fixed it:
```
strace /nix/store/2sh5sjlxsivni380xhd27n9wk3bzha47-brave-0.59.34/bin/brave
...
stat("/home/acyuta/.config/BraveSoftware/Brave-Browser", 0x7fff2669a870) = -1 EACCES (Permission denied)
...
```
Fixed permissions: `sudo chown acyuta: ~/.config/BraveSoftware`
Not sure how the permissions where messed up but this fixed it.
