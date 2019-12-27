From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage can fail when other nix builds are in progress
Date: Fri, 27 Dec 2019 08:52:45 +0000
Message-ID: <75888.c569224432@nixpkgs.nixlore.dev>
In-Reply-To: <75888@nixpkgs.nixlore.dev>
References: <75888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75888#issuecomment-569224432
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, cool. We know have a better idea on what's going on!

Like you, I don't like to ignore these errors. I also think we can miss other errors. So, let's try another way.

I'm wondering what is the tar behavior when we submit the list of files to tar instead. The idea would be to do something such as:
```
find /nix/store/PATH > list.txt
tar -T list.txt -c...f layer
```

Maybe tar will not detect the file changes since it didn't generate the list of files. Could you try this way?
