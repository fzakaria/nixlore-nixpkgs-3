From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinput-gestures: init at 2.32
Date: Tue, 20 Feb 2018 12:17:00 +0000
Message-ID: <34687.c366959721@nixpkgs.nixlore.dev>
In-Reply-To: <34687@nixpkgs.nixlore.dev>
References: <34687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34687#issuecomment-366959721
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have a look at this: https://github.com/peterhoeg/nixpkgs/commit/c2d671141dbff804e5da3ae6ab886d8b785e153d

I made some changes:

a) This is a python program so use ```python3Packages.buildPythonApplication``` which means the shebang is fixed for us (yours doesn't actually work without python3 in the global environment)

b) Patch the paths to the various programs

c) Patch the installation path to avoid the shuffling from /usr

d) Add a reference to wmctrl

e) Make it look for the default config file in the correct place

f) Drop the reference to xdotool which isn't used
