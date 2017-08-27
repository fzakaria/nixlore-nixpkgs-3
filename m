From: "moaxcp" <moaxcp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: notion missing fonts
Date: Sun, 27 Aug 2017 13:10:12 +0000
Message-ID: <28599.c325197420@nixpkgs.nixlore.dev>
In-Reply-To: <28599@nixpkgs.nixlore.dev>
References: <28599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28599#issuecomment-325197420
X-GitHub-Login: moaxcp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vyp looking at the source the patch modifies I noticed notion has implemented xft support already. The hash issue is strange to me. Maybe there is something wrong with my workflow. From the top dir of local branch I have been executing `nix-env -f . -i notion`. I expected nix to complain about the hash so I could change it to the expected hash but that never happened. Then I run a script containing

```
#!/usr/bin/env bash
Xephyr -ac -screen 800x600 -br -reset -terminate 2> /dev/null :3 &
sleep 10s
DISPLAY=:3.0 notion &
```

This opens notion which logs the font issues.

@Mic92 Thanks! I will try that out.
