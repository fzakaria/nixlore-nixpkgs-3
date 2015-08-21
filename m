From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools spams the logs
Date: Fri, 21 Aug 2015 08:59:41 +0000
Message-ID: <9262.c133340186@nixpkgs.nixlore.dev>
In-Reply-To: <9262@nixpkgs.nixlore.dev>
References: <9262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9262#issuecomment-133340186
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A really simple workaround:

```
# cat /etc/release 
COMMENT="This is needed for open-vm-tools"
DISTRIB_ID="NixOS"
DISTRIB_RELEASE="15.08pre67355.1357692 (Dingo)"
```

This shuts up the errors. I don't see any of this appearing in the ESXi interface though (v5.1).
