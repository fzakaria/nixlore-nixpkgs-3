From: "ElDavoo" <ElDavoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start X11 in Hyper-V VM because "no screen detected"
Date: Fri, 21 Apr 2023 14:52:07 +0000
Message-ID: <57290.c1517954662@nixpkgs.nixlore.dev>
In-Reply-To: <57290@nixpkgs.nixlore.dev>
References: <57290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57290#issuecomment-1517954662
X-GitHub-Login: ElDavoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got `/dev/fb0: Permission denied`. As written [here](https://discourse.nixos.org/t/possible-fix-for-dev-fb0-permission-denied-issue-with-x-gdm-on-hyperv/21540) , I had to:
`users.users.gdm { extraGroups = [ "video" ] }`  .
And also add my user to video group.
