From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ssh server secure configuration
Date: Fri, 16 Jan 2015 22:39:24 +0000
Message-ID: <5809.c70334328@nixpkgs.nixlore.dev>
In-Reply-To: <5809@nixpkgs.nixlore.dev>
References: <5809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5809#issuecomment-70334328
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My personal defaults are an rsa4096 key with ed25519 preferred. I wouldn't
mind this kind of change. It would be nice if we also tightened down cipher
suites / kex / macs. These would need to be made into options though.
On Jan 16, 2015 2:35 PM, "Alexander" notifications@github.com wrote:

> Currently, by default only DSA and ECDSA host keys are generated for ssh
> server. But this schemes are considered less secure than RSA or ED25519.
> This is good overview article:
> https://stribika.github.io/2015/01/04/secure-secure-shell.html
> Points there are:
> - DSA have weak 1024-bit key
> - ECDSA is using suspicious curve This is interesting too:
>   http://security.stackexchange.com/questions/5096/rsa-vs-dsa-for-ssh-authentication-keys
>   It referes that DSA and ECDSA keys in some situation can lead to leakage of
>   private key.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/5809.
