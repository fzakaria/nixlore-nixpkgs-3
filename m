From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: conda-shell: ping: socket: Operation not permitted
Date: Mon, 21 Jan 2019 13:50:06 +0000
Message-ID: <54401.c456080512@nixpkgs.nixlore.dev>
In-Reply-To: <54401@nixpkgs.nixlore.dev>
References: <54401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54401#issuecomment-456080512
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`conda` uses a [FHS chroot environment](https://nixos.org/nixpkgs/manual/#sec-fhs-environments), and it looks like none of the suid wrappers work in such environments. That's not ideal though tbh.
