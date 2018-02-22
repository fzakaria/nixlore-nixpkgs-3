From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium dead on release 17.09?
Date: Thu, 22 Feb 2018 01:11:22 +0000
Message-ID: <35296.c367533683@nixpkgs.nixlore.dev>
In-Reply-To: <35296@nixpkgs.nixlore.dev>
References: <35296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35296#issuecomment-367533683
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great thinking! @vcunat

Following the money, I found the target `mojo_platform_bindings` to build `base.mojom`, So I tried inserting it before the chrome target.
Strange thing is: The target building `message_port.mojom`, `mojo_bindings`, already depends on `mojo_platform_bindings` ... :-/
Perhaps this is an actual parallel build bug in `ninja` ... let's see if it helps.
Could somebody attempt the fix on hydra? I'm drunk, I shouldn't commit, right now. Also, I need to go to sleep. Good night.
