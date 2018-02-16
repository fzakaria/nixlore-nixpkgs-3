From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: invariant violation: no "data" output for enableSeparateDataOuput with custom outputs
Date: Fri, 16 Feb 2018 16:31:25 +0000
Message-ID: <35032.c366285948@nixpkgs.nixlore.dev>
In-Reply-To: <35032@nixpkgs.nixlore.dev>
References: <35032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35032#issuecomment-366285948
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know ... I didn't want to expose the `outputs` attribute to users of this code precisely because that opens up a can of worms. The builder is quite complex and full of assumptions that may or may not hold.

You can manipulate `outputs` in a somewhat controlled manner by providing your own `mkDerivation` function. It's just that when you do this, then you have a loaded shotgun pointed firmly at your foot and everyone assumes that you know why you are doing this. :-)
