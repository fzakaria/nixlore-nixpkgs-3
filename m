From: "jcrben" <jcrben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell breaks if bash is in scope
Date: Sun, 06 May 2018 07:03:39 +0000
Message-ID: <29960.c386858964@nixpkgs.nixlore.dev>
In-Reply-To: <29960@nixpkgs.nixlore.dev>
References: <29960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29960#issuecomment-386858964
X-GitHub-Login: jcrben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR pointed to above https://github.com/NixOS/nix/pull/1483 says that it's a backport...

On Darwin, I still get a broken shell if I run a pure shell (arrow buttons do not work):
![image](https://user-images.githubusercontent.com/5614134/39670711-4a67cc8c-50bf-11e8-9014-03091675ebe1.png)

Passing `-p bashInteractive` fixes the shell, but best if it's unbroken by default:
![image](https://user-images.githubusercontent.com/5614134/39670716-7a089660-50bf-11e8-91f6-da827b8be61a.png)

~~But on my NixOS 18.03 Thinkpad, not having the same problem.~~ nevermind, arrow keys are also broken on NixOS
