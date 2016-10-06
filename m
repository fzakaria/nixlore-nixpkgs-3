From: "pschuprikov" <pschuprikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSH X forwarding broken
Date: Thu, 06 Oct 2016 23:02:37 +0000
Message-ID: <19246.c252112404@nixpkgs.nixlore.dev>
In-Reply-To: <19246@nixpkgs.nixlore.dev>
References: <19246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19246#issuecomment-252112404
X-GitHub-Login: pschuprikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stumbled into this problem today. 

After looking through the code my first thought was that this [line](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/ssh/sshd.nix#L231) explains the behavior we see. Since `openssh.forwardX11` appears to be an ultimate variable that influences `programs.ssh.setXAuthLocation`. Everything else has lower priority. 

But then I looked at this [line](https://github.com/NixOS/nixpkgs/blob/f3c32cb2c1344c9a831bb9e4f47c1b20527dbe0b/nixos/modules/services/networking/ssh/sshd.nix#L88). And now  it started to look like an infinite recursion of some sort that resolves to `false`.
