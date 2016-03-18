From: "msackman" <msackman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go packages capture paths under /tmp
Date: Fri, 18 Mar 2016 14:42:53 +0000
Message-ID: <13995.c198391305@nixpkgs.nixlore.dev>
In-Reply-To: <13995@nixpkgs.nixlore.dev>
References: <13995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13995#issuecomment-198391305
X-GitHub-Login: msackman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking further about this, editing the binary at the end is going to be hard - ensuring that `drv-10` and `drv-9` end up with the same paths and thus binary isn't going to be easy. I suspect the only hope here is using some sort of fs namespace / chroot to make the `drv` directory become `/`
