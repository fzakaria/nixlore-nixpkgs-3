From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fzf: missing manpage
Date: Fri, 06 Jan 2017 07:45:44 +0000
Message-ID: <21706.c270849827@nixpkgs.nixlore.dev>
In-Reply-To: <21706@nixpkgs.nixlore.dev>
References: <21706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21706#issuecomment-270849827
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildGoPackage` defines `outputs = args.outputs or [ "bin" "out" ];`
What you could do is define `outputs = ["bind" "man" "out"];` and extend the `postInstall` to move the man pages to the `man` output.

http://nixos.org/nixpkgs/manual/#multiple-output-file-type-groups
