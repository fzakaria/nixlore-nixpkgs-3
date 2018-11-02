From: "egraether" <egraether@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcetrail: init at 2018.3.55
Date: Fri, 02 Nov 2018 13:07:20 +0000
Message-ID: <47594.c435373770@nixpkgs.nixlore.dev>
In-Reply-To: <47594@nixpkgs.nixlore.dev>
References: <47594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47594#issuecomment-435373770
X-GitHub-Login: egraether
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On first start Sourcetrail tries to find the java installation with `which java`, then by looking at `$JAVA_HOME`, then some standard locations. If the libjvm.so library is found, then that path is automatically set. Otherwise you can enter it manually in the preferences.

If the dlopen fails then the only reason I can think of is that Sourcetrail and the Java library are built for different architectures. Are you using the 64bit Sourcetrail build?
