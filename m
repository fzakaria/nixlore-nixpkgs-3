From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.virtualenvwrapper is broken
Date: Thu, 15 Dec 2016 23:32:03 +0000
Message-ID: <21168.c267475709@nixpkgs.nixlore.dev>
In-Reply-To: <21168@nixpkgs.nixlore.dev>
References: <21168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21168#issuecomment-267475709
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank's for reporting it!

It seems like virtualenvwrapper is broken since 80c6f9cb7. The tabs are required when using `<<-` syntax. I think it might be a better idea to use the `<<` syntax and completely remove the indentation because some editors/configurations might replace the tabs with spaces in the future again. Whereas no indentation at all is more "visible" to the user.

(btw. I fixed it)
