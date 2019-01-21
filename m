From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-image: amazon-init script checks for nix expressions in userdata correctly
Date: Mon, 21 Jan 2019 19:30:44 +0000
Message-ID: <50763.c456178405@nixpkgs.nixlore.dev>
In-Reply-To: <50763@nixpkgs.nixlore.dev>
References: <50763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50763#issuecomment-456178405
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One other comment I have is that after your change, the else branch of
```
if sed '/^\(#\|SSH_HOST_.*\)/d' < "$userData" | grep -q '\S'; then
```
doesn't have a warning and, more importantly, it doesn't terminate with `exit`.
