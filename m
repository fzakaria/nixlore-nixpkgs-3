From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_IDLE_(Python=E2=80=99s_Integrated_Development_and_Learning_?= =?utf-8?q?Environment)_fails_do_run?=
Date: Tue, 11 Feb 2020 08:23:41 +0000
Message-ID: <79484.c584522321@nixpkgs.nixlore.dev>
In-Reply-To: <79484@nixpkgs.nixlore.dev>
References: <79484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79484#issuecomment-584522321
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how to fix this in the general case. Here are some alternatives:

* Do nothing: just because python3 has an 'idle' that doesn't work by itself doesn't mean it's useless. One can manually add tkinter and other modules to build a custom environment like this: `nix-shell -p "python3.withPackages (ps: with ps; [ tkinter ... ])"`.
* Replace 'idle' with a script that says this is unsupported and point user to ways of getting working 'idle' (e.g. with python3Full).
* Remove 'idle'. When there is nothing to run it cannot fail.
