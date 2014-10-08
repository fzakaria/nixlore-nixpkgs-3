From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Suitable clang stdenv for Darwin
Date: Wed, 08 Oct 2014 19:18:37 +0000
Message-ID: <3661.c58411829@nixpkgs.nixlore.dev>
In-Reply-To: <3661@nixpkgs.nixlore.dev>
References: <3661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3661#issuecomment-58411829
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's what I meant about needing an Apple ID. It's not ideal, but it seems strictly better than the requireFile approach. You can manually add the file in question to the store as with RF, but if you don't want to bother you can also just give nix your creds. For the command-line tools in particular we might be able to avoid adc creds but it was the simplest path for now. Things needing a full Xcode (which I have another package for that I haven't pushed yet) will always need this sort of thing.

> On Oct 8, 2014, at 13:51, Ian-Woo Kim notifications@github.com wrote:
> 
> @copumpkin I have the following message now. Is this downloading necessary?
> 
> You need an adc_user attribute in your config to download files from Apple Developer Connection
> Thank you for your work!
> 
> —
> Reply to this email directly or view it on GitHub.
