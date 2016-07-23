From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Java and Java applications fail due to flaky java agents in JAVA_TOOL_OPTIONS
Date: Sat, 23 Jul 2016 16:05:52 +0000
Message-ID: <7082.c234725944@nixpkgs.nixlore.dev>
In-Reply-To: <7082@nixpkgs.nixlore.dev>
References: <7082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7082#issuecomment-234725944
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch 

[Ubuntu disabled jayatana by default](http://www.webupd8.org/2015/10/ubuntu-1510-and-1504-update-disables.html) (luckily they still ship it in `/usr/share/java/jayatanaag.jar`, which is useful for deb-installed Java applications, so they have less of an ugly UI by manually enabling the agent for them)

My comment still stands:

> the Nix-installed java could deploy a wrapper that checks and sanitize such java-agents (reporting warnings when needed). After all Nix should make every dependency explicit, and if java agents are used as a way to add optional dependencies, these should be disabled.
