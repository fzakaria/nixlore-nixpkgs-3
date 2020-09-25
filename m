From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS tests waitForUnit does not handle oneshots
Date: Fri, 25 Sep 2020 15:29:35 +0000
Message-ID: <62155.c698995640@nixpkgs.nixlore.dev>
In-Reply-To: <62155@nixpkgs.nixlore.dev>
References: <62155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62155#issuecomment-698995640
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did an attempt on this during last years NixCon.

The main idea was to somehow forward the Dbus system socket from outside the VM, so it's accessible from the test runner, and having something watch for events, instead of doing polling.

This never really went anywhere, but if someone would be up to experimenting with this, please speak up :-)
