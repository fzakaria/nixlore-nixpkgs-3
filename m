From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: USB redirect broken in virt-viewer
Date: Fri, 16 Mar 2018 18:02:53 +0000
Message-ID: <36533.c373797178@nixpkgs.nixlore.dev>
In-Reply-To: <36533@nixpkgs.nixlore.dev>
References: <36533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36533#issuecomment-373797178
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in #37184. If you do not wish to use polkit authentication and the setuid wrapper, you can now build the package with `withPolkit = false;` and use custom udev rules instead. See comments in code of #37184.
