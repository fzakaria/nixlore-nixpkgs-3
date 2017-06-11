From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium won't start under hardened profile
Date: Sun, 11 Jun 2017 11:40:21 +0000
Message-ID: <26511.c307623879@nixpkgs.nixlore.dev>
In-Reply-To: <26511@nixpkgs.nixlore.dev>
References: <26511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26511#issuecomment-307623879
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re suid vs userns, I think it's easier to audit a suid stub than it is to audit the privilege checks within the kernel in the presence of namespacing, so you might be better off with the suid sandbox ...
