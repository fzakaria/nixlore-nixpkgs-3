From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Container does not start after switching to 16.03
Date: Wed, 06 Jul 2016 13:44:13 +0000
Message-ID: <14381.c230775124@nixpkgs.nixlore.dev>
In-Reply-To: <14381@nixpkgs.nixlore.dev>
References: <14381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14381#issuecomment-230775124
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus
I've created an issue for non-removed network interfaces https://github.com/NixOS/nixpkgs/issues/16330

But yes, containers won't start when you change IP but don't change name, or change name but don't change IP, or change IP to existing one. 

I think, these basic checks are missing at container evaluation.
