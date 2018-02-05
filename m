From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: snapper: Doesn't take snapshots
Date: Mon, 05 Feb 2018 04:57:30 +0000
Message-ID: <34595.c362981714@nixpkgs.nixlore.dev>
In-Reply-To: <34595@nixpkgs.nixlore.dev>
References: <34595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34595#issuecomment-362981714
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try adding the following to your config:  
```
services.snapper.configs.root.extraConfig = ''
  TIMELINE_CREATE="yes"
'';
```
According to the man page (snapper-configs) the default is `no` for time line snapshots.
