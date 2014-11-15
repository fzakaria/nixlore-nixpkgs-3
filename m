From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutableUsers break if you have password file on a non-root partition
Date: Sat, 15 Nov 2014 20:17:02 +0000
Message-ID: <4990.c63189037@nixpkgs.nixlore.dev>
In-Reply-To: <4990@nixpkgs.nixlore.dev>
References: <4990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4990#issuecomment-63189037
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I suppose so
@puffnfresh From your config it seems that you've forgotten to set password hash/file for user inside configuration. When using mutableUsers=false, passwd doesn't work and /etc/shadow is regenerated on each boot. I think that maybe regeneration for mutableUsers was broken until recently, and we both got affected when it was finally fixed.
