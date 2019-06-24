From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mysql: don't run parts of mysqld.service as root
Date: Mon, 24 Jun 2019 01:06:38 +0000
Message-ID: <61589.c504805793@nixpkgs.nixlore.dev>
In-Reply-To: <61589@nixpkgs.nixlore.dev>
References: <61589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61589#issuecomment-504805793
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or did i miss something?

@thorstenweber83 Yes. The part you missed is that `mysql` on NixOS is insanely insecure out of the box and allows **anyone** to authenticate as the `root` `mysql` user. If you were to secure your `mysql` setup, which I hope you and everyone else has, this change will then likely (depending on how you secured) cause breakage for `ensureUsers` and `ensureDatabases` as you suggested.

I have been meaning to address the overall issue of an insecure `mysql` setup out of the box on NixOS for a while. I'll discuss with @flokli and will report back.
