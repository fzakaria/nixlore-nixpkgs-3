From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernel build error: "code model kernel does not support PIC mode"
Date: Fri, 23 Sep 2016 21:20:49 +0000
Message-ID: <18895.c249305339@nixpkgs.nixlore.dev>
In-Reply-To: <18895@nixpkgs.nixlore.dev>
References: <18895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18895#issuecomment-249305339
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, all kernel stuff needs to at least `hardeningDisable = [ "pic" ];` If the implementation had been based on gcc spec files instead this might have been somewhat smoother.
