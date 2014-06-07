From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add MacVim
Date: Sat, 07 Jun 2014 19:52:35 +0000
Message-ID: <2856.c45419554@nixpkgs.nixlore.dev>
In-Reply-To: <2856@nixpkgs.nixlore.dev>
References: <2856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2856#issuecomment-45419554
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cstrahan The duplication is just because the first line is telling which binary's paths it's going to print.

Another useful environment variable to set is `DYLD_PRINT_RPATHS=1`.  That will show you where it's going to try to find the libraries.

Can you show me the output from `otool -L` for the final executable?  Also, I'll merge your PR locally and try building it here.  Let me know if there are any additional changes I should apply, besides just deleting the rpath fixup section.
