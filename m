From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish-foreign-env: hide warnings when setting PATH
Date: Fri, 07 Jul 2017 23:45:14 +0000
Message-ID: <27227.c313817438@nixpkgs.nixlore.dev>
In-Reply-To: <27227@nixpkgs.nixlore.dev>
References: <27227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27227#issuecomment-313817438
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured it out, and it's easier than I thought it would be!

Instead of `fenv <somefile> ^ /dev/null`, we can just do `fenv <somefile> ^| grep -v 'set: Warning: $PATH entry ".*" is not valid (No such file or directory)'`.

I'll submit a NixOS PR as soon as I get a chance to test it at home (I've tested a fake version using `echo` on this macOS machine). :-)
