From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot start libreoffice after installation
Date: Wed, 11 Sep 2019 02:43:03 +0000
Message-ID: <67933.c530195862@nixpkgs.nixlore.dev>
In-Reply-To: <67933@nixpkgs.nixlore.dev>
References: <67933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67933#issuecomment-530195862
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can try a few things:

1. Launch like this: ```SAL_USE_VCLPLUGIN=gen scalc``` to force not using the gtk3 VCL UI
2. Run with ```strace``` to see if that gives you any more hints as to what is going on
3. Try with ```libreoffice-still``` instead of the ```-fresh``` version you're trying

I don't have access to any RHEL systems I'm afraid.
