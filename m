From: "babariviere" <babariviere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter-dev: Crashes when building web app (ro filesystem)
Date: Mon, 20 Apr 2020 19:22:09 +0000
Message-ID: <85574.c616757931@nixpkgs.nixlore.dev>
In-Reply-To: <85574@nixpkgs.nixlore.dev>
References: <85574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85574#issuecomment-616757931
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @GRBurst, thanks for your issue. After investigation, I found that the flutter is trying to rebuild its dependencies. One way to fix this would be to rebuild the package.

The nix `flutter` package is far from perfect. I would like to improve it but I don't know how to do it the proper way without taking a lot of time patching flutter source code.
This kind of behavior could be avoided by disabling versions dependencies and build a true "stateless" (I don't know how to say it haha) package.

I will try to disable dependencies check. It will take a little of my time. So, I won't be able to deliver a patch anytime soon, is it ok to you ?

By the way, thank you for the log. It was really helpful !
