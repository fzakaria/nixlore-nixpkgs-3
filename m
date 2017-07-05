From: "richardlarocque" <richardlarocque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: Explicitly configure password file
Date: Wed, 05 Jul 2017 01:36:16 +0000
Message-ID: <27131.c312976203@nixpkgs.nixlore.dev>
In-Reply-To: <27131@nixpkgs.nixlore.dev>
References: <27131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27131#issuecomment-312976203
X-GitHub-Login: richardlarocque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I admit to having done no manual testing and not having much clue why conflict resolution was necessary.  (My local branch *seems* to be up to date...)

 This is more of a proof-of-concept for #27130.  I have manually verified that
```
extraConf = "password_file /var/lib/mosquitto/passwd";
```
fixes the problem reported there.  So the change should be good at the Mosquitto level.

I'm less familiar with testing NixOS services, so I'm going to hope the Travis CI bot does a good enough job of that.
