From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env -i firefox provides invalid download link for SDK
Date: Tue, 24 Oct 2017 21:49:26 +0000
Message-ID: <30735.c339143566@nixpkgs.nixlore.dev>
In-Reply-To: <30735@nixpkgs.nixlore.dev>
References: <30735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30735#issuecomment-339143566
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... I'm pretty sure firefox does not depend on Oracle's JDK. In fact, it doesn't depend on any JDK. Something else is going on. 

That message is produced by the Oracle JDK package. You can see it here in the call to `requireFile`: https://github.com/NixOS/nixpkgs/blob/7ed75dc283d0892505ddf40f59b11649c8581870/pkgs/development/compilers/oraclejdk/jdk-linux-base.nix#L91
