From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Measure phase metrics in stdenv
Date: Wed, 05 Sep 2018 12:02:04 +0000
Message-ID: <45744.c418705139@nixpkgs.nixlore.dev>
In-Reply-To: <45744@nixpkgs.nixlore.dev>
References: <45744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45744#issuecomment-418705139
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then I was thinking about doing a similar thing, my idea was to simply unconditionally print a table like

```
phase | cpu time | wall time
```

at the very end of the build so that you could then fetch and parse it by asking nix for the build log. (Which, btw, begs for a nix feature that would allow to `nix copy` logs together with their derivations.)
