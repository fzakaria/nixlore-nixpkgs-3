From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Log stage-{1,2} output to secondary consoles
Date: Wed, 20 Jun 2018 16:36:55 +0000
Message-ID: <42255.c398815592@nixpkgs.nixlore.dev>
In-Reply-To: <42255@nixpkgs.nixlore.dev>
References: <42255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42255#issuecomment-398815592
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another approaches that might be worth trying instead of implementing this in shell scripts:

- https://github.com/limingth/sysvinit/blob/master/sysvinit-2.88dsf/src/bootlogd.c used in Debian I believe
- https://github.com/bitstreamout/showconsole used in SUSE

The advantage of these would be that they hook `/dev/console` itself, so systemd's output would also go to other consoles.
