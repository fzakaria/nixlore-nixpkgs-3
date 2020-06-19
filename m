From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ping6: raw socket: Operation not permitted
Date: Fri, 19 Jun 2020 22:30:33 +0000
Message-ID: <85345.c646882569@nixpkgs.nixlore.dev>
In-Reply-To: <85345@nixpkgs.nixlore.dev>
References: <85345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85345#issuecomment-646882569
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@8573 I wouldn't really mind as at least it makes `ping` and `ping6` consistent if `inetutils` is also installed. Though there are some drawbacks (at least the fact that we derive from upstream and it could cause unwanted dependencies on `ping6` as well as wrong assumptions and a bit of confusion).

There used to be a `ping6` binary in `iputils` but it was dropped after the functionality was merged into `ping`. There is some discussion about this in #22822. I guess we could evaluate this again.
