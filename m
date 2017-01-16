From: "dbeecham" <dbeecham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-tweak-tool-3.22 does not start; confused dependencies.
Date: Mon, 16 Jan 2017 15:40:08 +0000
Message-ID: <21851.c272894676@nixpkgs.nixlore.dev>
In-Reply-To: <21851@nixpkgs.nixlore.dev>
References: <21851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21851#issuecomment-272894676
X-GitHub-Login: dbeecham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somewhat. When I run gnome-tweak-tool which has been compiled against python3, I get this error:

    File "/nix/store/q8a3cdw476z6nnin69i731c15qpcgb7l-gnome-tweak-tool-3.22.0/lib/python3.5/site-packages/gtweak/app.py", line 87
        print "This does nothing. It is only a demonstration."

                                                            ^
    SyntaxError: Missing parentheses in call to 'print'



That's definitely a python2 print statement. Unless there is some weird patching taking place, I'd guess there is no python3 support in the library.

The solution I used was to add "python" as the first dependency in buildInputs of gnome-tweak-tool. That puts python2 before python3 in the PATH, and everything is fine. Seems a bit like a kludge, but it works.
