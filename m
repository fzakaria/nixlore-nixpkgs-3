From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Skype crashes when using qt4 built with gcc5.3. qt4-xml-patterns needs to be factored out. (was: Skype crash when starting in 16.03-beta)
Date: Sun, 27 Mar 2016 09:06:00 +0000
Message-ID: <14234.c202021953@nixpkgs.nixlore.dev>
In-Reply-To: <14234@nixpkgs.nixlore.dev>
References: <14234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14234#issuecomment-202021953
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found the same issue on Arch [bugtracker](https://bugs.archlinux.org/task/45204). They've fixed it by building Qt with clang (don't ask...). I've tried doing the same thing and yes, it fixed Skype. I have a [test branch](https://github.com/abbradar/nixpkgs/commit/64f1b10caa46e0f7ba1ed4776787ea4e3fcf60b4) but I'm unsure how to proceed -- we don't want to leave it just like this or everybody using Skype would wait for this special Qt to build.
