From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autofs documentation incorrect
Date: Fri, 07 Jul 2017 12:00:42 +0000
Message-ID: <27202.c313662710@nixpkgs.nixlore.dev>
In-Reply-To: <27202@nixpkgs.nixlore.dev>
References: <27202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27202#issuecomment-313662710
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following change might help:

```diff
- ${if cfg.debug then "exec &> /var/log/autofs" else ""}
+ ${if cfg.debug then "exec 2>&1 &> /var/log/autofs" else ""}
```
