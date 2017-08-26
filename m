From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Turn boot.kernelParams into an attribute set
Date: Sat, 26 Aug 2017 17:46:44 +0000
Message-ID: <28593.c325151387@nixpkgs.nixlore.dev>
In-Reply-To: <28593@nixpkgs.nixlore.dev>
References: <28593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28593#issuecomment-325151387
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For example if we want to set console=tty0 while already defined in another module, we can simply do so like this:
> ```
>  boot.kernelParams.console = lib.mkForce "tty0";
> ```

And if you actually want to have two (or more) console= args? Will that be possible? Ref. kernel documentation: https://www.kernel.org/doc/html/latest/admin-guide/serial-console.html, which shows an example with two console= args where order matters. (The last console= will be used when you open /dev/console.)
