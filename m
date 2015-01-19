From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enable /etc/rc.local compatibility via systemd
Date: Mon, 19 Jan 2015 17:33:39 +0000
Message-ID: <5848.c70531437@nixpkgs.nixlore.dev>
In-Reply-To: <5848@nixpkgs.nixlore.dev>
References: <5848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5848#issuecomment-70531437
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apart the fact that I disagree, however rc.local is supposed to fork stuff. In fact the systemd version of rc-local is forking: http://lxr.devzen.net/source/xref/systemd/units/rc-local.service.in

Then what happens if rc.local doesn't fork anything? It depends on what you are going to do with the service. As you can see not only it makes things harder just because you want to save some typing, it's also ambiguous because you don't actually know what is rc.local going to do.
