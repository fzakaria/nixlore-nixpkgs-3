From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] light: support brightness control keys
Date: Fri, 27 Jan 2023 13:49:57 +0000
Message-ID: <60804.c1406534419@nixpkgs.nixlore.dev>
In-Reply-To: <60804@nixpkgs.nixlore.dev>
References: <60804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60804#issuecomment-1406534419
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started thinking about a minor improvement(?): Sending D-Bus events when these keys are pressed, so one can set up a desktop environment to show brightness notifications when the brightness is adjusted with these keys. I'll test whether I can make it work and perhaps add to this PR, unless it's not considered good. Otherwise, I don't know how a desktop environment could be configured to show something like this when actkbd captures the key presses:

![image](https://user-images.githubusercontent.com/2195834/215102172-f2e3a2cd-d96b-49d6-92ac-15c1ec000a32.png)

And of course users don't need to care about the D-Bus events, so it shouldn't make anything worse. It would just make a nice notification feature possible.
