From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd timers can result in changed services not being restarted reliably
Date: Wed, 31 Oct 2018 10:36:19 +0000
Message-ID: <49415.c434638682@nixpkgs.nixlore.dev>
In-Reply-To: <49415@nixpkgs.nixlore.dev>
References: <49415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49415#issuecomment-434638682
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I actually think that that config is buggy!~~

It should be `ExecStopPre= consul leave`

`ExecStop` is responsible for killing the PID which `consul leave` doesn't do iirc

_edit_: Nope `consul leave` does exit the unit gracefully
