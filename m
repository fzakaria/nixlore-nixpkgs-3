From: "CharlesHD" <CharlesHD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSH X forwarding broken
Date: Fri, 07 Oct 2016 10:15:00 +0000
Message-ID: <19246.c252206901@nixpkgs.nixlore.dev>
In-Reply-To: <19246@nixpkgs.nixlore.dev>
References: <19246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19246#issuecomment-252206901
X-GitHub-Login: CharlesHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my opinion this is still a bogus behavior.
`programs.ssh.forwardX11` should request X11 forwarding by default for outgoing connections.
`service.openssh.forwardX11` should allow X11 forwarding for incoming connections. 
`programs.ssh.setXAuthLocation` should set xauth location. That's something you may want independently of the other two. (but the first two should implie setXAuthLocation to true).
